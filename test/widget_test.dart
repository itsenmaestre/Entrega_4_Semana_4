import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_3/main.dart';
import 'package:flutter_application_3/models/user.dart';

void main() {
  setUp(() {
    listUser = users.map((userJson) => User.vacca(userJson)).toList();
  });

  testWidgets('App builds and shows the user list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Mis Usuarios'), findsOneWidget);

    expect(find.byType(ListView), findsOneWidget);

    expect(find.text('Leanne Graham'), findsOneWidget);
  });

  testWidgets('Delete action removes a user from the list', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Leanne Graham'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline).first);
    await tester.pumpAndSettle();

    expect(find.text('Leanne Graham'), findsNothing);
  });

  testWidgets('Edit action opens the form with the user data', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.edit).first);
    await tester.pumpAndSettle();

    expect(find.text('Editar usuario'), findsOneWidget);

    final textFields = tester.widgetList<TextFormField>(find.byType(TextFormField));
    expect(textFields.isNotEmpty, isTrue);
    expect(textFields.first.controller!.text, 'Leanne Graham');
  });
}
