import 'package:flutter_test/flutter_test.dart';
import 'package:pet_social_app_ui/constants/number_constant.dart';
import 'package:pet_social_app_ui/constants/string_const.dart';
import 'package:pet_social_app_ui/main.dart';

void main() {
  testWidgets('Onboarding screen renders', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(NumberConstant.animSlow);
    expect(find.text(StringConst.learnMore), findsOneWidget);
  });

  testWidgets('Social feed renders after learn more', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump(NumberConstant.animSlow);
    await tester.tap(find.text(StringConst.learnMore));
    await tester.pump();
    await tester.pump(NumberConstant.animSlow);
    expect(find.text(StringConst.socialFeed), findsOneWidget);
    expect(find.text(StringConst.helenMaskoto), findsOneWidget);
  });
}
