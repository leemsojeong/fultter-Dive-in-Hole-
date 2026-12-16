import 'dart:math' as math;
import 'dart:ui';

import '../models/stage_model.dart';

/// 스테이지 규칙(배치, 흡수, 구멍 크기)을 모아 둔 곳. 화면 없이 테스트할 수 있다.
class StageService {
  static const double startRadius = 28;
  static const double maxRadius = 90;
  static const List<Color> palette = [
    Color(0xFFFFD166), // 노랑
    Color(0xFF06D6A0), // 민트
    Color(0xFFEF476F), // 분홍
    Color(0xFF4CC9F0), // 하늘
    Color(0xFFF8F9FA), // 흰색
  ];

  /// 놀이 공간 [area]에 물건 [count]개를 흩어 놓은 첫 상태.
  /// 같은 [seed]면 매번 같은 배치가 나온다.
  StageModel newGame(Size area, {required int count, required int seed}) {
    final center = area.center(Offset.zero);
    final random = math.Random(seed);
    final items = <StageItem>[];
    var tries = 0;
    while (items.length < count && tries < 5000) {
      tries++;
      final radius = 7 + random.nextDouble() * 7; // 반지름 7~14
      final margin = radius + 8;
      final p = Offset(
        margin + random.nextDouble() * (area.width - margin * 2),
        margin + random.nextDouble() * (area.height - margin * 2),
      );
      // 시작하자마자 흡수되지 않게 구멍 근처는 비운다.
      if ((p - center).distance < startRadius * 3) continue;
      // 물건끼리 겹치지 않게 한다.
      if (items.any(
        (it) => (it.center - p).distance < it.radius + radius + 6,
      )) {
        continue;
      }
      items.add(
        StageItem(
          center: p,
          radius: radius,
          color: palette[items.length % palette.length],
        ),
      );
    }
    return StageModel(
      items: items,
      holeCenter: center,
      holeRadius: startRadius,
    );
  }

  /// 구멍을 [delta]만큼 옮기고(놀이 공간 밖으로는 못 나감),
  /// 중심이 구멍 안에 들어온 물건을 흡수한다. 하나 먹을 때마다 반지름의 1/4만큼 커진다.
  StageModel moveHole(StageModel state, Offset delta, Size area) {
    final moved = state.holeCenter + delta;
    final hole = Offset(
      moved.dx.clamp(0, area.width),
      moved.dy.clamp(0, area.height),
    );
    var radius = state.holeRadius;
    final left = <StageItem>[];
    for (final it in state.items) {
      if ((it.center - hole).distance <= radius) {
        radius = math.min(maxRadius, radius + it.radius * 0.25);
      } else {
        left.add(it);
      }
    }
    return state.copyWith(items: left, holeCenter: hole, holeRadius: radius);
  }
}
