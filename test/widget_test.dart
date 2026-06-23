import 'package:flutter_test/flutter_test.dart';
import 'package:lifejp_app/app.dart';

void main() {
  testWidgets('LifeJP アプリが起動できる', (WidgetTester tester) async {
    // アプリ全体をビルドする
    await tester.pumpWidget(const LifeJPApp());
    await tester.pumpAndSettle();

    // アプリ名が表示されることを確認する
    expect(find.text('LifeJP'), findsOneWidget);
  });
}
