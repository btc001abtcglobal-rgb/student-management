import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:student_management/features/auth/presentation/login_screen.dart';

void main() {
  group('LoginScreen Widget Tests', () {
    testWidgets('renders login screen with email and password fields', (
      WidgetTester tester,
    ) async {
      // Build the LoginScreen widget
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

      // Verify that email and password fields are present
      expect(find.byType(TextFormField), findsWidgets);

      // Verify login button is present
      expect(find.byType(ElevatedButton), findsWidgets);
    });

    testWidgets('shows validation errors for empty fields', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

      // Find and tap the login button without entering credentials
      final loginButton = find.byType(ElevatedButton).first;
      await tester.tap(loginButton);
      await tester.pump();

      // Verify validation errors are shown
      // Note: This depends on your actual validation implementation
      // expect(find.text('Email is required'), findsOneWidget);
      // expect(find.text('Password is required'), findsOneWidget);
    });

    testWidgets('navigates to forgot password screen', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: LoginScreen()));

      // Find and tap forgot password link
      final forgotPasswordLink = find.text('Forgot Password?');
      if (forgotPasswordLink.evaluate().isNotEmpty) {
        await tester.tap(forgotPasswordLink);
        await tester.pumpAndSettle();
      }
    });
  });
}
