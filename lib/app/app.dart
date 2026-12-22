import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/body/body_screen.dart';
import '../features/insights/insights_screen.dart';
import '../features/today/today_screen.dart';
import '../features/train/train_screen.dart';
import '../notifications/reminders.dart' show reminderTaps;
import '../shared/nav_bar.dart';
import '../shared/theme.dart';
import 'providers.dart';

class GymApp extends StatelessWidget {
  const GymApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Gym',
    theme: gymTheme(Brightness.light),
    darkTheme: gymTheme(Brightness.dark),
    themeMode: ThemeMode.dark, // dark by default (spec 04 §2)
    home: const HomeShell(),
  );
}

/// Bottom bar: Today · Train · Body · Insights (spec 04 §3).
class HomeShell extends ConsumerStatefulWidget {
  const HomeShell({super.key});

  @override
  ConsumerState<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends ConsumerState<HomeShell> {
  int tab = 0;
  int _previous = 0;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // Reschedule reminders whenever the plan changes (data, settings, time).
    ref.listenManual(reminderPlanProvider, (_, plan) {
      if (plan != null) ref.read(reminderSchedulerProvider).apply(plan);
    }, fireImmediately: true);
    // Back from the background: refresh time-based cards and reminders,
    // and read new Health Connect data.
    _lifecycle = AppLifecycleListener(
      onResume: () {
        ref.invalidate(minuteTickProvider);
        ref.invalidate(healthAccessProvider);
        _sync();
        _backup();
      },
    );
    _sync();
    _backup();
    reminderTaps.addListener(_openToday);
  }

  void _select(int i) {
    if (i == tab) return;
    setState(() {
      _previous = tab;
      tab = i;
    });
  }

  Future<void> _sync() async {
    try {
      await ref.read(healthSyncRunnerProvider).run();
    } catch (e) {
      debugPrint('Health Connect sync failed: $e');
    }
  }

  /// The weekly backup, when one is due (decision #36).
  Future<void> _backup() async {
    try {
      await ref.read(backupRepositoryProvider).backUp();
    } catch (e) {
      debugPrint('Backup failed: $e');
    }
  }

  /// A tapped notification opens Today, where its card is; the training
  /// reminder opens Train.
  void _openToday() {
    final p = reminderTaps.value;
    if (p == null || !mounted) return;
    _select(p.startsWith('training:') ? 1 : 0);
  }

  @override
  void dispose() {
    reminderTaps.removeListener(_openToday);
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      TodayScreen(onTrain: () => _select(1)),
      const TrainScreen(),
      const BodyScreen(),
      const InsightsScreen(),
    ];
    return Scaffold(
      body: TabSwitch(
        index: tab,
        from: _previous,
        child: IndexedStack(index: tab, children: pages),
      ),
      bottomNavigationBar: GymNavBar(
        index: tab,
        onSelect: _select,
        items: const [
          GymNavItem(
            icon: Icons.calendar_today_outlined,
            selectedIcon: Icons.calendar_today,
            label: 'Today',
          ),
          GymNavItem(
            key: ValueKey('tab-train'),
            icon: Icons.fitness_center,
            selectedIcon: Icons.fitness_center,
            label: 'Train',
          ),
          GymNavItem(
            icon: Icons.monitor_weight_outlined,
            selectedIcon: Icons.monitor_weight,
            label: 'Body',
          ),
          GymNavItem(
            icon: Icons.bar_chart_rounded,
            selectedIcon: Icons.bar_chart_rounded,
            label: 'Insights',
          ),
        ],
      ),
    );
  }
}
