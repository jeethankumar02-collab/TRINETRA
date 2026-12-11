import 'package:flutter_test/flutter_test.dart';
import 'package:vision_assist/app.dart';

void main() {
  testWidgets('VisionAssist home screen renders core actions', (tester) async {
    await tester.pumpWidget(const VisionAssistApp());

    expect(find.text('VisionAssist'), findsOneWidget);
    expect(find.text('Detect Objects'), findsOneWidget);
    expect(find.text('Read Text'), findsOneWidget);
    expect(find.text('Describe Surroundings'), findsOneWidget);
    expect(find.text('Navigation Assistance'), findsOneWidget);
    expect(find.text('Voice Assistant'), findsOneWidget);
  });
}
