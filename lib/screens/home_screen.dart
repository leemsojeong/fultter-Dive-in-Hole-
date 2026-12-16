import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../widgets/hole.dart';
import '../widgets/menu_button.dart';
import '../widgets/space_scaffold.dart';

/// 2. 홈: 게임 시작 버튼과 채팅 버튼.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Hole(size: 96),
              const SizedBox(height: 24),
              const ScreenTitle('홈'),
              const SizedBox(height: 48),
              MenuButton(
                label: '게임 시작',
                onPressed: () =>
                    Navigator.of(context).pushNamed(AppRoutes.stage),
              ),
              const SizedBox(height: 16),
              MenuButton(
                label: '채팅',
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
