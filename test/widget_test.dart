import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mcavcmapp/main.dart';

void main() {
  testWidgets('renders guest home', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: McavcmApp()));
    await tester.pumpAndSettle();
    expect(find.text('Logar'), findsOneWidget);
  });
}
