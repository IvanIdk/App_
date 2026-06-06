import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:app_estudios/main.dart';

void main() {
  testWidgets('App loads after init', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: EstudioAnaApp()));
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
