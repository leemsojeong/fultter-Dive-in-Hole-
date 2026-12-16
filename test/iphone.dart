import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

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

/// 사각형이 안전 영역(다이내믹 아일랜드 아래, 홈 바 위) 안에 있는지 검사한다.
void expectInsideSafeArea(Rect rect) {
  expect(rect.top, greaterThanOrEqualTo(59));
  expect(rect.bottom, lessThanOrEqualTo(852 - 34));
  expect(rect.left, greaterThanOrEqualTo(0));
  expect(rect.right, lessThanOrEqualTo(393));
}

/// 스테이지의 물건을 하나도 남김없이 구멍으로 끌어가 흡수한다.
Future<void> absorbAllItems(WidgetTester tester) async {
  const itemKey = ValueKey('stage-item');
  const holeKey = ValueKey('stage-hole');
  for (var guard = 0; guard < 200; guard++) {
    final items = find.byKey(itemKey);
    if (items.evaluate().isEmpty) return;
    final target = tester.getCenter(items.first);
    final hole = tester.getCenter(find.byKey(holeKey));
    final gesture = await tester.startGesture(hole);
    final step = (target - hole) / 10;
    for (var i = 0; i < 10; i++) {
      await gesture.moveBy(step);
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await tester.pump(const Duration(milliseconds: 16));
  }
  fail('물건을 다 흡수하지 못했다');
}
