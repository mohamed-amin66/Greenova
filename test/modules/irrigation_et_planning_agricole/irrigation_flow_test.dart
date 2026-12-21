import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:greenova/core/theme/app_theme.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/screens/irrigation_home_screen.dart';
import 'package:greenova/modules/irrigation_et_planning_agricole/services/location_service.dart';
import 'package:provider/provider.dart';

import '../profil_et_identification_de_lagriculteur/test_helpers.dart';

Future<void> scrollTo(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 200, scrollable: find.byType(Scrollable).first);
  await tester.pumpAndSettle();
}

Finder keyStartingWith(String prefix) =>
    find.byWidgetPredicate((w) => w.key is ValueKey<String> && (w.key! as ValueKey<String>).value.startsWith(prefix));

void main() {
  testWidgets('programme → rappel → arrosage noté → historique', (tester) async {
    tester.view.physicalSize = const Size(1200, 2600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    // Lundi 21 décembre 2026, 9h00
    final env = TestEnv(clock: () => DateTime(2026, 12, 21, 9));
    await env.irrigation.load();
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: env.irrigation),
          Provider<LocationService>.value(value: env.location),
        ],
        child: MaterialApp(theme: AppTheme.lightTheme, home: const IrrigationHomeScreen()),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Aucun programme : on en crée un
    expect(find.text('Aucun programme'), findsOneWidget);
    await tester.tap(find.byKey(const Key('planning_create_schedule')));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const Key('sched_plot')), 'A3');
    await tester.enterText(find.byKey(const Key('sched_crop')), 'Tomates');
    await tester.tap(find.text('Jours fixes'));
    await tester.pumpAndSettle();

    // Aucun jour choisi → erreur
    await tester.tap(find.byKey(const Key('sched_day_1')));
    await tester.tap(find.byKey(const Key('sched_day_4')));
    await tester.pumpAndSettle();
    await scrollTo(tester, find.byKey(const Key('sched_save')));
    await tester.tap(find.byKey(const Key('sched_save')));
    await tester.pumpAndSettle();
    expect(env.irrigation.schedules, isEmpty);
    await scrollTo(tester, find.text('Choisissez au moins un jour.'));
    expect(find.text('Choisissez au moins un jour.'), findsOneWidget);

    // Lundi + jeudi à 7h00 (valeur par défaut)
    await tester.tap(find.byKey(const Key('sched_day_1')));
    await tester.tap(find.byKey(const Key('sched_day_4')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Lun, Jeu à 07h00'), findsOneWidget);

    // Position GPS de la parcelle
    await scrollTo(tester, find.byKey(const Key('sched_gps')));
    await tester.tap(find.byKey(const Key('sched_gps')));
    await tester.pumpAndSettle();
    expect(find.text('Position de la parcelle enregistrée'), findsOneWidget);

    await scrollTo(tester, find.byKey(const Key('sched_reminder_30')));
    await tester.tap(find.byKey(const Key('sched_reminder_30')));
    await scrollTo(tester, find.byKey(const Key('sched_save')));
    await tester.tap(find.byKey(const Key('sched_save')));
    await tester.pumpAndSettle();

    final schedule = env.irrigation.schedules.single;
    expect(schedule.name, 'A3 · Tomates');
    expect(schedule.weekdays, [1, 4]);
    expect(schedule.reminderMinutesBefore, 30);
    expect(schedule.hasPlotLocation, isTrue);
    expect(env.reminders.rescheduleCalls, greaterThan(0));
    expect(env.irrigation.scheduledReminders, greaterThan(0));

    // 2. Planning : l'arrosage de 7h00 est à faire maintenant
    expect(find.text('Maintenant · 07h00'), findsOneWidget);
    await tester.tap(keyStartingWith('planned_done_').first);
    await tester.pumpAndSettle();

    // 3. Noter l'arrosage : l'eau est estimée d'après le débit du programme
    expect(find.text('PRÉVU AU PLANNING'), findsOneWidget);
    await tester.enterText(find.byKey(const Key('rec_duration')), '90');
    await tester.pumpAndSettle();
    final water = tester.widget<TextFormField>(find.byKey(const Key('rec_water')));
    expect(water.controller!.text, '1600'); // 800 L / 45 min × 90 min

    await tester.tap(find.byKey(const Key('rec_gps')));
    await tester.pumpAndSettle();
    expect(find.text('À 0 m de la parcelle'), findsOneWidget);

    await scrollTo(tester, find.byKey(const Key('rec_soil_wet')));
    await tester.tap(find.byKey(const Key('rec_soil_wet')));
    await tester.tap(find.byKey(const Key('rec_weather_sunny')));
    await scrollTo(tester, find.byKey(const Key('rec_notes')));
    await tester.enterText(find.byKey(const Key('rec_notes')), 'Fuite au goutteur du rang 2');
    await scrollTo(tester, find.byKey(const Key('rec_save')));
    await tester.tap(find.byKey(const Key('rec_save')));
    await tester.pumpAndSettle();

    final record = env.irrigation.records.single;
    expect(record.durationMinutes, 90);
    expect(record.waterLitres, 1600);
    expect(record.notes, 'Fuite au goutteur du rang 2');
    expect(record.hasLocation, isTrue);
    expect(find.text('Fait'), findsWidgets);

    // 4. Historique
    await tester.tap(find.byKey(const Key('tab_history')));
    await tester.pumpAndSettle();
    expect(find.text('A3 · Tomates'), findsOneWidget);
    expect(find.text('Saisi à 0 m'), findsOneWidget);
    expect(find.text('Sol humide'), findsOneWidget);
    expect(find.text('Fuite au goutteur du rang 2'), findsOneWidget);

    // 5. Programmes : pause
    await tester.tap(find.byKey(const Key('tab_schedules')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('reminders_status')), findsOneWidget);
    await tester.tap(find.byKey(Key('schedule_switch_${schedule.id}')));
    await tester.pumpAndSettle();
    expect(find.text('En pause'), findsOneWidget);
    expect(env.irrigation.scheduledReminders, 0);
  });
}
