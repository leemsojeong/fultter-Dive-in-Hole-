import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:hello_world/app_routes.dart';
import 'package:hello_world/main.dart';

import 'iphone.dart';

/// 화면 모양 검사: 아이폰 15 프로에서 가려지거나 넘치는 곳이 없는지.
void main() {
  testWidgets('앱을 열면 오프닝 화면과 홈 버튼이 보인다', (tester) async {
    await tester.pumpWidget(const DiveInHoleApp());

    expect(find.text('Dive in Hole'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, '홈'), findsOneWidget);
  });

  testWidgets('아이폰 15 프로: 오프닝 제목과 홈 버튼이 안전 영역 안에 있다', (tester) async {
    useIphone15Pro(tester);
    await tester.pumpWidget(const DiveInHoleApp());

    expectInsideSafeArea(tester.getRect(find.text('Dive in Hole')));
    expectInsideSafeArea(
      tester.getRect(find.widgetWithText(FilledButton, '홈')),
    );
    expect(tester.takeException(), isNull);
  });

  for (final route in [
    AppRoutes.opening,
    AppRoutes.home,
    AppRoutes.chat,
    AppRoutes.stage,
    AppRoutes.ranking,
  ]) {
    testWidgets('아이폰 15 프로: 큰 글자 설정(3배)에서도 $route 화면이 넘치지 않는다', (tester) async {
      useIphone15Pro(tester);
      tester.platformDispatcher.textScaleFactorTestValue = 3.0;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(DiveInHoleApp(initialRoute: route));
      await tester.pump(const Duration(milliseconds: 100));

      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('상태 표시줄은 흰 글자(어두운 배경용)', (tester) async {
    await tester.pumpWidget(const DiveInHoleApp());

    final region = tester.widget<AnnotatedRegion<SystemUiOverlayStyle>>(
      find.byType(AnnotatedRegion<SystemUiOverlayStyle>).first,
    );
    expect(region.value.statusBarBrightness, Brightness.dark);
  });
}
