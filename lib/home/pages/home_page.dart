import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../common/widgets/hole.dart';
import '../../common/widgets/menu_button.dart';
import '../../common/widgets/space_scaffold.dart';
import '../controllers/home_controller.dart';

/// 2. 홈: 게임 시작 버튼과 채팅 버튼.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = HomeController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = _controller.state;
    return SpaceScaffold(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Hole(size: 96),
              const SizedBox(height: 24),
              ScreenTitle(state.title),
              const SizedBox(height: 48),
              MenuButton(
                label: state.startLabel,
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.stage),
              ),
              const SizedBox(height: 16),
              MenuButton(
                label: state.chatLabel,
                primary: false,
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.chat),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
