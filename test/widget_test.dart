import 'package:flutter_test/flutter_test.dart';
import 'package:learning_platform/main.dart';

void main() {
  testWidgets('loads the learning platform shell app', (tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.byType(MyApp), findsOneWidget);
  });
}
