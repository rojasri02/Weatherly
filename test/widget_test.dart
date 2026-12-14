import 'package:flutter_test/flutter_test.dart';
import 'package:weatherly/main.dart';

void main() {
  testWidgets('Weatherly app starts', (WidgetTester tester) async {
    await tester.pumpWidget(const WeatherlyApp());

    expect(find.text('Weatherly'), findsOneWidget);
  });
}