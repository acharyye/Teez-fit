import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_app/data/daily_repository.dart';
import 'package:gym_app/data/database.dart';
import 'package:gym_app/widget/home_widget.dart';

/// Home-screen widget (decision #31): Coffee · Meal · Snack, each one tap.
void main() {
  test('each widget button logs one entry, like the Quick log', () async {
    final db = AppDatabase(NativeDatabase.memory());
    final now = DateTime(2026, 11, 25, 14, 10);
    final repo = DailyRepository(db, clock: () => now);
    for (final a in widgetActions) {
      await logFromWidget(repo, a);
    }
    final cups = await repo.watchCaffeine('2026-11-25').first;
    expect(cups.single.amount, 1);
    expect(cups.single.type, 'coffee');
    final meals = await repo.watchMeals('2026-11-25').first;
    expect(meals.map((m) => m.size), ['meal', 'snack']);
    await db.close();
  });
}
