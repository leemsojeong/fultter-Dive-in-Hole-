import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../common/widgets/hole.dart';
import '../../common/widgets/menu_button.dart';
import '../../common/widgets/space_scaffold.dart';
import '../controllers/opening_controller.dart';

/// 1. 오프닝(메인): 앱을 열면 처음 뜨는 화면. 홈 버튼 하나.
class OpeningPage extends StatefulWidget {
  const OpeningPage({super.key});

  @override
  State<OpeningPage> createState() => _OpeningPageState();
}

class _OpeningPageState extends State<OpeningPage> {
  final _controller = OpeningController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = _controller.state;
    return SpaceScaffold(
      child: LayoutBuilder(
        builder: (context, constraints) {
          // 구멍 크기는 화면 너비의 60%, 높이의 35% 중 작은 값.
          final holeSize = math.min(
            constraints.maxWidth * 0.6,
            constraints.maxHeight * 0.35,
          );
          return Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Hole(size: holeSize),
                  const SizedBox(height: 40),
                  ScreenTitle(state.title, fontSize: 40),
                  const SizedBox(height: 12),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      state.subtitle,
                      maxLines: 1,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 48),
                  MenuButton(
                    label: '홈',
                    // 오프닝은 한 번만 보면 되므로 홈으로 갈아 끼운다.
                    onPressed: () =>
                        Navigator.of(context)
                            .pushReplacementNamed(AppRoutes.home),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
