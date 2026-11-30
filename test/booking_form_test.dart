import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sideriver_hotel_app/main.dart';
import 'package:sideriver_hotel_app/pages/dashboard_page.dart';
import 'package:sideriver_hotel_app/pages/room_list_page.dart';

void main() {
  testWidgets('Signup form shows validation errors when submitted empty', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SideRiverHotelApp());

    final signupButton = find.byKey(const Key('signup_button'));
    await tester.ensureVisible(signupButton);
    await tester.tap(signupButton);
    await tester.pumpAndSettle();

    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(find.text('Password must be at least 6 characters'), findsOneWidget);
  });

  testWidgets('Valid signup navigates to Dashboard page', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const SideRiverHotelApp());

    await tester.enterText(
      find.byKey(const Key('signup_name_field')),
      'Muhammad Mokhtarin',
    );
    await tester.enterText(
      find.byKey(const Key('signup_email_field')),
      'mokhtarin@example.com',
    );
    await tester.enterText(
      find.byKey(const Key('signup_password_field')),
      'password123',
    );
    await tester.enterText(
      find.byKey(const Key('signup_confirm_password_field')),
      'password123',
    );

    final signupButton = find.byKey(const Key('signup_button'));
    await tester.ensureVisible(signupButton);
    await tester.tap(signupButton);
    await tester.pumpAndSettle();

    expect(find.text('Welcome back, Guest!'), findsOneWidget);
  });

  testWidgets('Dashboard shows Check-in and Check-out Date Pickers', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardPage()));

    expect(find.byKey(const Key('check_in_date_button')), findsOneWidget);
    expect(find.byKey(const Key('check_out_date_button')), findsOneWidget);
    expect(find.text('2 Nights'), findsOneWidget);
  });

  testWidgets('Room List filters rooms by Radio Button type', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: RoomListPage()));

    expect(find.text('Rooms (4)'), findsOneWidget);

    final suiteRadio = find.byKey(const Key('room_type_suite_radio'));
    await tester.ensureVisible(suiteRadio);
    await tester.tap(suiteRadio);
    await tester.pumpAndSettle();

    expect(find.text('Rooms (1)'), findsOneWidget);
    expect(find.text('SideRiver Suite'), findsOneWidget);
  });
}
