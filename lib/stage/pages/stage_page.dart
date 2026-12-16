import 'package:flutter/gestures.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../common/format.dart';
import '../../common/widgets/hole.dart';
import '../../common/widgets/space_scaffold.dart';
import '../controllers/stage_controller.dart';
import '../models/stage_model.dart';

/// 4. 스테이지: 손가락으로 구멍을 끌고 다니며 물건을 흡수한다.
///
/// 물건이 구멍 안으로 들어오면 사라지고 구멍이 조금 커진다.
/// 모든 물건을 흡수하면 버튼 없이 자동으로 순위 화면으로 넘어간다.
class StagePage extends StatefulWidget {
  const StagePage({super.key, this.itemCount = 12, this.seed = 7});

  /// 흩어 놓을 물건 수.
  final int itemCount;

  /// 물건 위치를 정하는 씨앗값. 같은 값이면 매번 같은 배치가 나온다.
  final int seed;

  @override
  State<StagePage> createState() => _StagePageState();
}

class _StagePageState extends State<StagePage>
    with SingleTickerProviderStateMixin {
  late final StageController _controller;
  late final Ticker _ticker;

  @override
  void initState() {
    super.initState();
    _controller = StageController(
      itemCount: widget.itemCount,
      seed: widget.seed,
    );
    // 화면이 그려질 때마다 경과 시간을 갱신한다.
    _ticker = createTicker(_controller.tick)..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _onDrag(DragUpdateDetails details) {
    final cleared = _controller.drag(details.delta);
    if (!cleared) return;
    // 목적(모두 흡수)을 이루면 게임 오버: 걸린 시간을 들고 순위 화면으로.
    _ticker.stop();
    Navigator.of(context).pushReplacementNamed(
      AppRoutes.ranking,
      arguments: _controller.state!.elapsed,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      child: ListenableBuilder(
        listenable: _controller,
        builder: (context, _) {
          final state = _controller.state;
          return Column(
            children: [
              _Header(
                left: state?.items.length ?? widget.itemCount,
                elapsed: state?.elapsed ?? Duration.zero,
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    _controller.setUp(constraints.biggest);
                    return GestureDetector(
                      key: const ValueKey('stage-area'),
                      behavior: HitTestBehavior.opaque,
                      // 손가락이 닿은 순간부터 움직인 만큼 구멍이 따라온다.
                      dragStartBehavior: DragStartBehavior.down,
                      onPanUpdate: _onDrag,
                      child: _Board(state: _controller.state!),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// 위쪽 줄: 남은 물건 수와 흐른 시간.
class _Header extends StatelessWidget {
  const _Header({required this.left, required this.elapsed});

  final int left;
  final Duration elapsed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Row(
        children: [
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                '남은 물건 $left개',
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
                formatSeconds(elapsed),
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 게임판: 물건들과 구멍.
class _Board extends StatelessWidget {
  const _Board({required this.state});

  final StageModel state;

  @override
  Widget build(BuildContext context) {
    final hole = state.holeCenter;
    final r = state.holeRadius;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        for (final it in state.items)
          Positioned(
            key: ObjectKey(it),
            left: it.center.dx - it.radius,
            top: it.center.dy - it.radius,
            child: _ItemDot(item: it),
          ),
        Positioned(
          left: hole.dx - r,
          top: hole.dy - r,
          child: Hole(key: const ValueKey('stage-hole'), size: r * 2),
        ),
      ],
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
