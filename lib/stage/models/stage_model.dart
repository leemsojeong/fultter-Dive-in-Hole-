import 'dart:ui';

/// 화면에 흩어진 작은 물건(빛나는 구슬) 하나.
class StageItem {
  final Offset center;
  final double radius;
  final Color color;

  const StageItem({
    required this.center,
    required this.radius,
    required this.color,
  });
}

/// 스테이지 한 판의 상태.
class StageModel {
  /// 아직 흡수하지 않은 물건.
  final List<StageItem> items;

  /// 구멍 중심과 반지름(논리 픽셀).
  final Offset holeCenter;
  final double holeRadius;

  /// 시작부터 지금까지 흐른 시간.
  final Duration elapsed;

  const StageModel({
    this.items = const [],
    this.holeCenter = Offset.zero,
    this.holeRadius = 28,
    this.elapsed = Duration.zero,
  });

  /// 목적(모든 물건 흡수)을 이뤘는지.
  bool get isCleared => items.isEmpty;

  StageModel copyWith({
    List<StageItem>? items,
    Offset? holeCenter,
    double? holeRadius,
    Duration? elapsed,
  }) {
    return StageModel(
      items: items ?? this.items,
      holeCenter: holeCenter ?? this.holeCenter,
      holeRadius: holeRadius ?? this.holeRadius,
      elapsed: elapsed ?? this.elapsed,
    );
  }
}
