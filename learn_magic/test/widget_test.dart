import 'package:flutter_test/flutter_test.dart';
import 'package:learn_magic/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const LearnMagicApp());
    await tester.pump();
    expect(find.text('Choose your\ninterests:'), findsOneWidget);
  });
}
