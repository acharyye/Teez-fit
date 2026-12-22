import 'dart:ui' show DartPluginRegistrant;

import 'package:flutter/widgets.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;

import '../data/daily_repository.dart';
import '../data/open_database.dart';
import 'planner.dart';

/// Applies a [ReminderPlan]. The app uses [LocalReminders]; tests use a fake.
abstract class ReminderScheduler {
  Future<void> apply(ReminderPlan plan);
}

class NoReminders implements ReminderScheduler {
  const NoReminders();
  @override
  Future<void> apply(ReminderPlan plan) async {}
}

/// The payload of the last tapped notification; the app shell opens Today
/// (Train for the training reminder).
final reminderTaps = ValueNotifier<String?>(null);

const _proteinActions = {
  'protein_yes': 'yes',
  'protein_partly': 'partly',
  'protein_no': 'no',
};

const _channel = AndroidNotificationDetails(
  'checkins',
  'Check-ins and reminders',
  channelDescription: 'Morning and evening check-ins, missed sessions',
  importance: Importance.defaultImportance,
  priority: Priority.defaultPriority,
);

NotificationDetails _details(PlannedReminder r) => NotificationDetails(
  android: AndroidNotificationDetails(
    _channel.channelId,
    _channel.channelName,
    channelDescription: _channel.channelDescription,
    importance: _channel.importance,
    priority: _channel.priority,
    styleInformation: BigTextStyleInformation(r.body),
    actions: r.hasProteinActions
        ? const [
            AndroidNotificationAction('protein_yes', 'Yes'),
            AndroidNotificationAction('protein_partly', 'Partly'),
            AndroidNotificationAction('protein_no', 'No'),
          ]
        : r.kind == ReminderKind.training
        // Opens the app on Train, like tapping the notification.
        ? const [
            AndroidNotificationAction(
              'start',
              'Start session',
              showsUserInterface: true,
            ),
          ]
        : null,
  ),
);

/// Local notifications (spec 04 §5) through flutter_local_notifications.
/// Times are converted to UTC instants one by one (no repeating schedule),
/// so daylight-saving changes need no time zone database.
class LocalReminders implements ReminderScheduler {
  LocalReminders._();

  static final instance = LocalReminders._();
  final _plugin = FlutterLocalNotificationsPlugin();

  String? _applied;

  Future<void> init() async {
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_stat_gym'),
      ),
      onDidReceiveNotificationResponse: (r) => reminderTaps.value = r.payload,
      onDidReceiveBackgroundNotificationResponse: onReminderAction,
    );
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp ?? false) {
      reminderTaps.value = launch!.notificationResponse?.payload;
    }
  }

  /// For the background sync job: scheduling only, no tap handling.
  Future<void> initBackground() => _plugin.initialize(
    settings: const InitializationSettings(
      android: AndroidInitializationSettings('@drawable/ic_stat_gym'),
    ),
  );

  /// Asks for the Android 13+ notification permission.
  Future<bool> requestPermission() async =>
      await _plugin
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission() ??
      false;

  @override
  Future<void> apply(ReminderPlan plan) async {
    if (plan.signature == _applied) return;
    _applied = plan.signature;
    try {
      await _plugin.cancelAllPendingNotifications();
      for (final id in plan.cancelShown) {
        await _plugin.cancel(id: id);
      }
      // Exact (owner's choice, decision #28): USE_EXACT_ALARM is granted at
      // install. Inexact only if Android ever refuses exact alarms.
      final exact =
          await _plugin
              .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin
              >()
              ?.canScheduleExactNotifications() ??
          false;
      for (final r in plan.schedule) {
        await _plugin.zonedSchedule(
          id: r.id,
          title: r.title,
          body: r.body,
          payload: r.payload,
          scheduledDate: tz.TZDateTime.from(r.at, tz.UTC),
          notificationDetails: _details(r),
          androidScheduleMode: exact
              ? AndroidScheduleMode.exactAllowWhileIdle
              : AndroidScheduleMode.inexactAllowWhileIdle,
        );
      }
    } catch (e, st) {
      _applied = null;
      debugPrint('Reminder scheduling failed: $e\n$st');
    }
  }
}

/// Protein Yes / Partly / No tapped in the evening notification. Runs in a
/// background isolate (the app may not be running) and saves the evening
/// check-in with all scheduled supplements as taken, as the pre-ticked card
/// would (spec 04 §5).
@pragma('vm:entry-point')
Future<void> onReminderAction(NotificationResponse r) async {
  final protein = _proteinActions[r.actionId];
  final p = parsePayload(r.payload);
  if (protein == null || p == null) return;
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  final db = openAppDatabase();
  try {
    await DailyRepository(db).saveEvening(
      date: p.date,
      protein: protein,
      settings: await db.loadSettings(),
      proteinTarget: p.proteinTarget,
      source: 'notification',
    );
  } finally {
    await db.close();
  }
}
