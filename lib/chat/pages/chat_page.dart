import 'package:material_ui/material_ui.dart';

import '../../app_routes.dart';
import '../../common/widgets/menu_button.dart';
import '../../common/widgets/space_scaffold.dart';
import '../controllers/chat_controller.dart';

/// 3. 채팅: 지금은 빈 페이지. 제목과 홈으로 돌아가는 버튼만 있다.
class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _controller = ChatController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = _controller.state;
    return SpaceScaffold(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
        child: Column(
          children: [
            ScreenTitle(state.title),
            Expanded(
              child: Center(
                child: Text(
                  state.emptyMessage,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, color: Colors.white54),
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
