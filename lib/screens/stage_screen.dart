import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../ranking.dart';
import '../widgets/hole.dart';
import '../widgets/space_scaffold.dart';

/// 화면에 흩어진 작은 물건(별 조각) 하나.
class StageItem {
  StageItem({required this.center, required this.radius, required this.color});

  final Offset center;
  final double radius;
  final Color color;
}

/// 4. 스테이지: 손가락으로 구멍을 끌고 다니며 물건을 흡수한다.
///
/// 물건이 구멍 안으로 들어오면 사라지고 구멍이 조금 커진다.
/// 모든 물건을 흡수하면 버튼 없이 자동으로 순위 화면으로 넘어간다.
class StageScreen extends StatefulWidget {
  const StageScreen({super.key, this.itemCount = 12, this.seed = 7});

  /// 흩어 놓을 물건 수.
  final int itemCount;

  /// 물건 위치를 정하는 씨앗값. 같은 값이면 매번 같은 배치가 나온다.
  final int seed;

  @override
  State<StageScreen> createState() => _StageScreenState();
}

class _StageScreenState extends State<StageScreen>
    with SingleTickerProviderStateMixin {
  static const double _startRadius = 28;
  static const double _maxRadius = 90;
  static const List<Color> _palette = [
    Color(0xFFFFD166), // 노랑
    Color(0xFF06D6A0), // 민트
    Color(0xFFEF476F), // 분홍
    Color(0xFF4CC9F0), // 하늘
    Color(0xFFF8F9FA), // 흰색
  ];

  late final Ticker _ticker;
  Duration _elapsed = Duration.zero;

  List<StageItem>? _items;
  Offset? _holeCenter;
  double _holeRadius = _startRadius;
  Size _area = Size.zero;
  bool _finished = false;

  @override
  void initState() {
    super.initState();
    // 화면이 그려질 때마다 경과 시간을 갱신한다.
    _ticker = createTicker((elapsed) => setState(() => _elapsed = elapsed))
      ..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    super.dispose();
  }

  /// 놀이 공간 크기가 정해지면 한 번만 구멍과 물건을 배치한다.
  void _setUp(Size area) {
    _area = area;
    if (_items != null) return;
    final center = area.center(Offset.zero);
    _holeCenter = center;
    final random = math.Random(widget.seed);
    final items = <StageItem>[];
    var tries = 0;
    while (items.length < widget.itemCount && tries < 5000) {
      tries++;
      final radius = 7 + random.nextDouble() * 7; // 반지름 7~14
      final margin = radius + 8;
      final p = Offset(
        margin + random.nextDouble() * (area.width - margin * 2),
        margin + random.nextDouble() * (area.height - margin * 2),
      );
      // 시작하자마자 흡수되지 않게 구멍 근처는 비운다.
      if ((p - center).distance < _startRadius * 3) continue;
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
          color: _palette[items.length % _palette.length],
        ),
      );
    }
    _items = items;
  }

  void _onDrag(DragUpdateDetails details) {
    if (_finished || _holeCenter == null) return;
    final moved = _holeCenter! + details.delta;
    setState(() {
      // 구멍 중심이 놀이 공간 밖으로 나가지 않게 막는다.
      _holeCenter = Offset(
        moved.dx.clamp(0, _area.width),
        moved.dy.clamp(0, _area.height),
      );
      _absorb();
    });
    if (_items!.isEmpty) _finish();
  }

  /// 중심이 구멍 안에 들어온 물건을 없애고 그만큼 구멍을 키운다.
  void _absorb() {
    final eaten = _items!
        .where((it) => (it.center - _holeCenter!).distance <= _holeRadius)
        .toList();
    for (final it in eaten) {
      _items!.remove(it);
      _holeRadius = math.min(_maxRadius, _holeRadius + it.radius * 0.25);
    }
  }

  /// 목적(모두 흡수)을 이루면 게임 오버: 걸린 시간을 들고 순위 화면으로.
  void _finish() {
    _finished = true;
    _ticker.stop();
    Navigator.of(context)
        .pushReplacementNamed(AppRoutes.ranking, arguments: _elapsed);
  }

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Row(
              children: [
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerLeft,
                    child: Text(
                      '남은 물건 ${_items?.length ?? widget.itemCount}개',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: Alignment.centerRight,
                    child: Text(
                      formatSeconds(_elapsed),
                      style: const TextStyle(fontSize: 18),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                _setUp(constraints.biggest);
                final hole = _holeCenter!;
                return GestureDetector(
                  key: const ValueKey('stage-area'),
                  behavior: HitTestBehavior.opaque,
                  // 손가락이 닿은 순간부터 움직인 만큼 구멍이 따라온다.
                  dragStartBehavior: DragStartBehavior.down,
                  onPanUpdate: _onDrag,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      for (final it in _items!)
                        Positioned(
                          key: ObjectKey(it),
                          left: it.center.dx - it.radius,
                          top: it.center.dy - it.radius,
                          child: _ItemDot(item: it),
                        ),
                      Positioned(
                        left: hole.dx - _holeRadius,
                        top: hole.dy - _holeRadius,
                        child: Hole(
                          key: const ValueKey('stage-hole'),
                          size: _holeRadius * 2,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// 물건 그림: 반짝이는 작은 구슬.
class _ItemDot extends StatelessWidget {
  const _ItemDot({required this.item});

  final StageItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      key: const ValueKey('stage-item'),
      width: item.radius * 2,
      height: item.radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          center: const Alignment(-0.35, -0.35),
          colors: [Colors.white, item.color],
          stops: const [0.0, 0.6],
        ),
      ),
    );
  }
}
