import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:hello_world/main.dart';

/// 아이폰 15 프로 화면을 흉내 낸다.
/// 논리 해상도 393×852pt, 배율 3배(실제 1179×2556px),
/// 위쪽 안전 영역 59pt(다이내믹 아일랜드), 아래쪽 34pt(홈 인디케이터).
void useIphone15Pro(WidgetTester tester) {
  tester.view.physicalSize = const Size(1179, 2556);
  tester.view.devicePixelRatio = 3.0;
  tester.view.padding = const FakeViewPadding(top: 59 * 3, bottom: 34 * 3);
  tester.view.viewPadding = const FakeViewPadding(top: 59 * 3, bottom: 34 * 3);
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('Hello, World! is shown', (WidgetTester tester) async {
    await tester.pumpWidget(const HelloWorldApp());

    expect(find.text('Hello, World!'), findsOneWidget);
  });

  testWidgets('아이폰 15 프로: 글자가 안전 영역 안에 있다', (tester) async {
    useIphone15Pro(tester);
    await tester.pumpWidget(const HelloWorldApp());

    final rect = tester.getRect(find.text('Hello, World!'));
    expect(rect.top, greaterThanOrEqualTo(59));
    expect(rect.bottom, lessThanOrEqualTo(852 - 34));
    expect(rect.left, greaterThanOrEqualTo(0));
    expect(rect.right, lessThanOrEqualTo(393));
    expect(tester.takeException(), isNull);
  });

  testWidgets('아이폰 15 프로: 큰 글자 설정(3배)에서도 넘치지 않는다', (tester) async {
    useIphone15Pro(tester);
    tester.platformDispatcher.textScaleFactorTestValue = 3.0;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(const HelloWorldApp());

    expect(find.text('Hello, World!'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('상태 표시줄은 흰 글자(어두운 배경용)', (tester) async {
    await tester.pumpWidget(const HelloWorldApp());

    final region = tester.widget<AnnotatedRegion<SystemUiOverlayStyle>>(
      find.byType(AnnotatedRegion<SystemUiOverlayStyle>).first,
    );
    expect(region.value.statusBarBrightness, Brightness.dark);
  });
}
