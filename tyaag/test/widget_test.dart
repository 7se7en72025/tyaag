import 'package:flutter_test/flutter_test.dart';
import 'package:tyaag/main.dart';

void main() {
  testWidgets('App starts', (WidgetTester tester) async {
    await tester.pumpWidget(const TyaagApp());
    expect(find.text('Tyaag'), findsOneWidget);
  });
}
