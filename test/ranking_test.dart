import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:hello_world/common/format.dart';
import 'package:hello_world/ranking/controllers/ranking_controller.dart';
import 'package:hello_world/ranking/models/ranking_model.dart';
import 'package:hello_world/ranking/pages/ranking_page.dart';
import 'package:hello_world/ranking/services/ranking_service.dart';

import 'iphone.dart';

Participant p(String name, int ms, {bool me = false}) => Participant(
  name: name,
  time: Duration(milliseconds: ms),
  isMe: me,
);

void main() {
  final service = RankingService();

  test('빨리 끝낸 순서(시간 오름차순)로 1등부터 매긴다', () {
    final ranked = service.rank([
      p('다', 30000),
      p('나', 12000, me: true),
      p('가', 20000),
    ]);

    expect(ranked.map((e) => e.participant.name), ['나', '가', '다']);
    expect(ranked.map((e) => e.rank), [1, 2, 3]);
  });

  test('기록이 같으면 같은 등수, 다음 등수는 건너뛴다', () {
    final ranked = service.rank([p('A', 10000), p('B', 10000), p('C', 15000)]);

    expect(ranked.map((e) => e.rank), [1, 1, 3]);
  });

  test('컨트롤러: 내 기록이 예시 참가자 사이 알맞은 자리에 들어간다', () {
    final controller = RankingController(
      myTime: const Duration(milliseconds: 20000),
    );
    final names = controller.state.entries.map((e) => e.participant.name);

    expect(names, ['별똥별', '나', '달토끼', '은하수', '혜성']);
  });

  test('시간은 소수 한 자리 초로 보여 준다', () {
    expect(formatSeconds(const Duration(milliseconds: 12345)), '12.3초');
  });

  testWidgets('참가자 수만큼 줄이 생기고 위에서부터 1등~마지막 등수로 나온다', (tester) async {
    useIphone15Pro(tester);
    final others = [for (var i = 1; i <= 7; i++) p('참가자$i', 10000 + i * 3000)];
    await tester.pumpWidget(
      MaterialApp(
        onGenerateRoute: (_) => MaterialPageRoute(
          // 내 기록 14.5초 → 참가자1(13초) 다음인 2등이어야 한다.
          settings: const RouteSettings(
            arguments: Duration(milliseconds: 14500),
          ),
          builder: (_) => RankingPage(others: others),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('참가자 8명 · 빨리 다 삼킨 순서'), findsOneWidget);
    for (var rank = 1; rank <= 8; rank++) {
      expect(find.text('$rank등'), findsOneWidget);
    }
    final ys = [
      for (var rank = 1; rank <= 8; rank++)
        tester.getCenter(find.text('$rank등')).dy,
    ];
    expect(ys, orderedEquals([...ys]..sort()));
    final meRow = find.byKey(const ValueKey('rank-row-나'));
    expect(
      find.descendant(of: meRow, matching: find.text('2등')),
      findsOneWidget,
    );
  });
}
