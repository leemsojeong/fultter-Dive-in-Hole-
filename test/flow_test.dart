import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:hello_world/main.dart';
import 'package:hello_world/chat/pages/chat_page.dart';
import 'package:hello_world/home/pages/home_page.dart';
import 'package:hello_world/opening/pages/opening_page.dart';
import 'package:hello_world/ranking/pages/ranking_page.dart';
import 'package:hello_world/stage/pages/stage_page.dart';

import 'iphone.dart';

/// 화면 동선 검사: 오프닝 → 홈 → 채팅 → 홈 → 스테이지 → (자동) 순위 → 홈
void main() {
  testWidgets('버튼을 누르면 정해진 화면으로 이동한다', (tester) async {
    useIphone15Pro(tester);
    await tester.pumpWidget(const DiveInHoleApp());
    expect(find.byType(OpeningPage), findsOneWidget);

    // 오프닝의 홈 버튼 → 홈
    await tester.tap(find.text('홈'));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(OpeningPage), findsNothing);

    // 홈의 채팅 버튼 → 채팅
    await tester.tap(find.text('채팅'));
    await tester.pumpAndSettle();
    expect(find.byType(ChatPage), findsOneWidget);

    // 채팅의 홈으로 버튼 → 홈
    await tester.tap(find.text('홈으로'));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(ChatPage), findsNothing);

    // 홈의 게임 시작 버튼 → 스테이지 (시계가 계속 돌아서 pumpAndSettle 대신 pump)
    await tester.tap(find.text('게임 시작'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    expect(find.byType(StagePage), findsOneWidget);
  });

  testWidgets('물건을 모두 흡수하면 버튼 없이 순위 화면으로 넘어가고, 홈으로 돌아간다', (tester) async {
    useIphone15Pro(tester);
    await tester.pumpWidget(const DiveInHoleApp());
    await tester.tap(find.text('홈'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('게임 시작'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('남은 물건 12개'), findsOneWidget);
    await absorbAllItems(tester);

    // 아무 버튼도 누르지 않았는데 순위 화면이 떠야 한다.
    await tester.pumpAndSettle();
    expect(find.byType(StagePage), findsNothing);
    expect(find.byType(RankingPage), findsOneWidget);
    expect(find.text('나'), findsOneWidget);

    // 순위의 홈으로 버튼 → 홈. 홈이 맨 아래 화면이라 더 뒤로 갈 곳이 없다.
    await tester.tap(find.text('홈으로'));
    await tester.pumpAndSettle();
    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(RankingPage), findsNothing);
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    expect(navigator.canPop(), isFalse);
  });

  testWidgets('구멍이 물건을 삼키면 물건이 줄고 구멍이 커진다', (tester) async {
    useIphone15Pro(tester);
    await tester.pumpWidget(const MaterialApp(home: StagePage(itemCount: 3)));
    await tester.pump();

    const holeKey = ValueKey('stage-hole');
    final before = tester.getSize(find.byKey(holeKey)).width;
    final item = tester.getCenter(
      find.byKey(const ValueKey('stage-item')).first,
    );
    final hole = tester.getCenter(find.byKey(holeKey));
    final gesture = await tester.startGesture(hole);
    for (var i = 0; i < 10; i++) {
      await gesture.moveBy((item - hole) / 10);
      await tester.pump(const Duration(milliseconds: 16));
    }
    await gesture.up();
    await tester.pump();

    expect(find.text('남은 물건 2개'), findsOneWidget);
    expect(tester.getSize(find.byKey(holeKey)).width, greaterThan(before));
  });
}
