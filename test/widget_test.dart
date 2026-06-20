import 'package:flutter_test/flutter_test.dart';
import 'package:module_15_assignment/app.dart';

void main() {
  testWidgets('Personal profile screen loads properly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Md Hasan'), findsOneWidget);
    expect(find.text('Flutter Developer'), findsOneWidget);
    expect(find.text('Follow'), findsOneWidget);
    expect(find.text('View Profile'), findsOneWidget);
    expect(find.text('Interests'), findsOneWidget);
  });
}
