import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'test_helpers.dart';

Future<void> scrollTo(WidgetTester tester, Key key) => tester.scrollUntilVisible(
      find.byKey(key),
      200,
      scrollable: find.byType(Scrollable).first,
    );

void usePhoneScreen(WidgetTester tester) {
  // Grand écran : la police de test (Ahem) est beaucoup plus large que Roboto.
  tester.view.physicalSize = const Size(1200, 2400);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

Future<void> enterPin(WidgetTester tester, String pin) async {
  for (final d in pin.split('')) {
    await tester.tap(find.byKey(Key('pin_key_$d')).first);
    await tester.pump();
  }
  await tester.pumpAndSettle();
}

void main() {
  testWidgets(
    'création du profil, PIN, verrouillage manuel et automatique',
    (tester) async {
      usePhoneScreen(tester);
      final env = TestEnv();
      await env.load();
      await tester.pumpWidget(env.app());
      await tester.pumpAndSettle();

      // 1. Premier lancement : création du profil
      expect(find.text('Bienvenue sur Greenova'), findsOneWidget);
      await scrollTo(tester, const Key('setup_continue'));
      await tester.tap(find.byKey(const Key('setup_continue')));
      await tester.pumpAndSettle();
      expect(find.text('Veuillez saisir le prénom'), findsOneWidget);

      await tester.enterText(find.byKey(const Key('field_first_name')), 'Salma');
      await tester.enterText(find.byKey(const Key('field_last_name')), 'Ben Ali');
      await tester.enterText(
        find.byKey(const Key('field_farm_name')),
        'Ferme des Oliviers',
      );
      await tester.enterText(find.byKey(const Key('field_area')), '12,5');
      await scrollTo(tester, const Key('setup_continue'));
      await tester.tap(find.byKey(const Key('setup_continue')));
      await tester.pumpAndSettle();

      // 2. PIN + confirmation erronée puis correcte
      expect(find.text('Choisissez un code PIN'), findsOneWidget);
      await enterPin(tester, '1234');
      expect(find.text('Confirmez votre code'), findsOneWidget);
      await enterPin(tester, '9999');
      expect(
        find.text('Les codes ne correspondent pas. Recommencez.'),
        findsOneWidget,
      );
      await enterPin(tester, '1234');
      await enterPin(tester, '1234');

      // 3. Tableau de bord avec le nom du profil
      expect(find.text('Bonjour, Salma 👋'), findsOneWidget);
      expect(env.farmer.farm!.totalArea, 12.5);

      // 4. Verrouillage manuel, mauvais puis bon PIN
      env.auth.lock();
      await tester.pumpAndSettle();
      expect(find.text('Application verrouillée'), findsOneWidget);
      await enterPin(tester, '0000');
      expect(find.textContaining('Code incorrect'), findsOneWidget);
      await enterPin(tester, '1234');
      expect(find.text('Application verrouillée'), findsNothing);

      // 5. Verrouillage automatique après inactivité (5 min par défaut)
      await tester.pump(const Duration(seconds: 299));
      expect(env.auth.isLocked, isFalse);
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();
      expect(find.text('Application verrouillée'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    },
  );

  testWidgets('modification du profil depuis l\'onglet Profil', (tester) async {
    usePhoneScreen(tester);
    final env = TestEnv();
    await env.load();
    await env.farmer.saveProfile(
      firstName: 'Salma',
      lastName: 'Ben Ali',
      farmName: 'Ferme des Oliviers',
    );
    await env.auth.setupPin('1234', farmerId: env.farmer.farmer!.id);

    await tester.pumpWidget(env.app());
    await tester.pumpAndSettle();
    await tester.tap(find.text('Profil'));
    await tester.pumpAndSettle();
    expect(find.text('Salma Ben Ali'), findsWidgets);

    await scrollTo(tester, const Key('profile_edit'));
    await tester.tap(find.byKey(const Key('profile_edit')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('field_first_name')), 'Amira');
    await scrollTo(tester, const Key('field_location'));
    await tester.enterText(find.byKey(const Key('field_location')), 'Sfax');
    await scrollTo(tester, const Key('edit_profile_save'));
    await tester.tap(find.byKey(const Key('edit_profile_save')));
    await tester.pumpAndSettle();

    expect(find.text('Amira Ben Ali'), findsWidgets);
    await scrollTo(tester, const Key('profile_edit'));
    expect(find.text('Sfax'), findsOneWidget);
    expect(env.farmer.farmer!.firstName, 'Amira');

    env.auth.lock();
    await tester.pumpWidget(const SizedBox());
  });
}
