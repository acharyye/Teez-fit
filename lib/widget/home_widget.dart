import 'dart:ui' show DartPluginRegistrant;

import 'package:flutter/widgets.dart';
import 'package:home_widget/home_widget.dart';

import '../data/daily_repository.dart';
import '../data/open_database.dart';

/// The Android widget class (android/.../GymWidgetProvider.kt).
const _provider = 'GymWidgetProvider';

/// The button that shows "✓" for a moment after a tap.
const _doneKey = 'done';

/// Widget buttons (decision #31): Coffee now, Meal now, Snack now.
const widgetActions = {'coffee', 'meal', 'snack'};

/// Registers [onWidgetAction] for the widget's buttons.
Future<void> initHomeWidget() =>
    HomeWidget.registerInteractivityCallback(onWidgetAction);

/// Logs what a widget button stands for, exactly like the Quick log
/// buttons: one cup of coffee, one meal or one snack, now.
Future<void> logFromWidget(DailyRepository repo, String action) async {
  switch (action) {
    case 'coffee':
      await repo.logCaffeine();
    case 'meal' || 'snack':
      await repo.logMeal(action);
  }
}

/// A widget button was tapped. Runs in a background isolate (the app may be
/// closed), logs the entry, then shows "✓" on that button for a moment.
@pragma('vm:entry-point')
Future<void> onWidgetAction(Uri? uri) async {
  final action = uri?.host;
  if (!widgetActions.contains(action)) return;
  WidgetsFlutterBinding.ensureInitialized();
  DartPluginRegistrant.ensureInitialized();
  final db = openAppDatabase();
  try {
    await logFromWidget(DailyRepository(db), action!);
  } finally {
    await db.close();
  }
  await _flash(action);
}

Future<void> _flash(String action) async {
  try {
    await HomeWidget.saveWidgetData<String>(_doneKey, action);
    await HomeWidget.updateWidget(name: _provider);
    await Future<void>.delayed(const Duration(milliseconds: 1500));
    await HomeWidget.saveWidgetData<String>(_doneKey, null);
    await HomeWidget.updateWidget(name: _provider);
  } catch (e) {
    debugPrint('Widget update failed: $e');
  }
}
