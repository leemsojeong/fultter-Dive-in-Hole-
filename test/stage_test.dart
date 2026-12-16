import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:hello_world/stage/controllers/stage_controller.dart';
import 'package:hello_world/stage/services/stage_service.dart';

/// 스테이지 규칙 검사(화면 없이).
void main() {
  const area = Size(393, 700);
  final service = StageService();

  test('같은 씨앗값이면 물건 배치가 매번 같고, 모두 놀이 공간 안에 있다', () {
    final a = service.newGame(area, count: 12, seed: 7);
    final b = service.newGame(area, count: 12, seed: 7);

    expect(a.items.length, 12);
    expect(
      a.items.map((e) => e.center).toList(),
      b.items.map((e) => e.center).toList(),
    );
    for (final it in a.items) {
      expect(it.center.dx - it.radius, greaterThanOrEqualTo(0));
      expect(it.center.dy - it.radius, greaterThanOrEqualTo(0));
      expect(it.center.dx + it.radius, lessThanOrEqualTo(area.width));
      expect(it.center.dy + it.radius, lessThanOrEqualTo(area.height));
    }
  });

  test('시작할 때는 구멍 근처에 물건이 없어 바로 흡수되지 않는다', () {
    final start = service.newGame(area, count: 12, seed: 7);
    final after = service.moveHole(start, Offset.zero, area);

    expect(after.items.length, 12);
  });

  test('구멍이 물건 위로 가면 흡수하고 커진다', () {
    final start = service.newGame(area, count: 3, seed: 1);
    final target = start.items.first;
    final after = service.moveHole(
      start,
      target.center - start.holeCenter,
      area,
    );

    expect(after.items, isNot(contains(target)));
    expect(after.holeRadius, greaterThan(start.holeRadius));
  });

  test('구멍은 놀이 공간 밖으로 나가지 않는다', () {
    final start = service.newGame(area, count: 3, seed: 1);
    final after = service.moveHole(start, const Offset(-5000, 5000), area);

    expect(after.holeCenter, Offset(0, area.height));
  });

  test('컨트롤러: 마지막 물건을 흡수하는 순간 게임이 끝난다', () {
    final controller = StageController(itemCount: 2, seed: 3)..setUp(area);
    final items = [...controller.state!.items];

    expect(
      controller.drag(items[0].center - controller.state!.holeCenter),
      isFalse,
    );
    expect(controller.isFinished, isFalse);
    // 이미 흡수된 경우도 있으니 남은 것만 차례로.
    var finished = false;
    for (final it in items.skip(1)) {
      if (!controller.state!.items.contains(it)) continue;
      finished = controller.drag(it.center - controller.state!.holeCenter);
    }
    expect(finished || controller.isFinished, isTrue);
    expect(controller.state!.isCleared, isTrue);
  });
}
