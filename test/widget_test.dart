import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ai_resume_builder/main.dart';
import 'package:ai_resume_builder/providers/resume_provider.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ResumeProvider()),
        ],
        child: const ResumeBuilderApp(),
      ),
    );

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}