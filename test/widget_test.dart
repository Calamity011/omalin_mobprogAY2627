
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:omalin_mobprog/main.dart';

void main() {
  testWidgets('Kwentuhan app loads successfully',
      (WidgetTester tester) async {

    await tester.pumpWidget(const SocialApp());

    expect(find.text('Kwentuhan'), findsOneWidget);

    expect(find.byIcon(Icons.home), findsOneWidget);
    expect(find.byIcon(Icons.people), findsOneWidget);
    expect(find.byIcon(Icons.notifications), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);
  });
}
