import 'package:material_ui/material_ui.dart';

import '../app_routes.dart';
import '../widgets/menu_button.dart';
import '../widgets/space_scaffold.dart';

/// 3. 채팅: 지금은 빈 페이지. 제목과 홈으로 돌아가는 버튼만 있다.
class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SpaceScaffold(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
        child: Column(
          children: [
            const ScreenTitle('채팅'),
            const Expanded(
              child: Center(
                child: Text(
                  '아직 준비 중이에요',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.white54),
                ),
              ),
            ),
            MenuButton(
              label: '홈으로',
              primary: false,
              onPressed: () =>
                  Navigator.of(context)
                      .popUntil(ModalRoute.withName(AppRoutes.home)),
            ),
          ],
        ),
      ),
    );
  }
}
