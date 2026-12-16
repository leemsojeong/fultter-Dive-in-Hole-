import 'package:material_ui/material_ui.dart';

import 'screens/chat_screen.dart';
import 'screens/home_screen.dart';
import 'screens/opening_screen.dart';
import 'screens/ranking_screen.dart';
import 'screens/stage_screen.dart';

/// 화면 이름과 화면을 한곳에 모아 둔 목록(건물 안내도).
///
/// 버튼은 화면 파일을 직접 부르지 않고 여기 있는 이름으로만 이동한다.
/// 스테이지가 늘어나면 이름 한 줄과 목록 한 줄만 추가하면 된다.
abstract final class AppRoutes {
  static const opening = '/';
  static const home = '/home';
  static const chat = '/chat';
  static const stage = '/stage';
  static const ranking = '/ranking';

  static Map<String, WidgetBuilder> get table => {
    opening: (_) => const OpeningScreen(),
    home: (_) => const HomeScreen(),
    chat: (_) => const ChatScreen(),
    stage: (_) => const StageScreen(),
    ranking: (_) => const RankingScreen(),
  };
}
