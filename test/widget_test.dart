import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'modules/profil_et_identification_de_lagriculteur/test_helpers.dart';

void main() {
  testWidgets('Greenova app smoke test', (WidgetTester tester) async {
    final env = TestEnv();
    await env.load();
    await tester.pumpWidget(env.app());
    await tester.pumpAndSettle();

    expect(find.byType(MaterialApp), findsOneWidget);
    // Sans profil, l'application démarre sur la création du profil.
    expect(find.text('Bienvenue sur Greenova'), findsOneWidget);
  });
}
