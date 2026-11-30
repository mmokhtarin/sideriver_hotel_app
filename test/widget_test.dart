import 'package:flutter_test/flutter_test.dart';
import 'package:sideriver_hotel_app/main.dart';

void main() {
  testWidgets('App launches on Signup Page', (WidgetTester tester) async {
    await tester.pumpWidget(const SideRiverHotelApp());

    expect(find.text('Create Your Account'), findsOneWidget);
    expect(find.text('SIDERIVER HOTEL'), findsOneWidget);
  });
}
