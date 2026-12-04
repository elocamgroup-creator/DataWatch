import 'package:flutter_test/flutter_test.dart';
import 'package:app/main.dart';

void main() {
  testWidgets('DataWatch app loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const DataWatchApp());

    expect(find.text('DataWatch'), findsWidgets);
    expect(find.text('Your Network. Your Data. Your Control.'), findsOneWidget);
  });
}