import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'app_routes.dart';
import 'common/theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // 세로 화면으로 고정한다. (iOS는 Info.plist에서도 세로만 허용)
  SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
  runApp(const DiveInHoleApp());
}

/// 앱 전체. 처음에는 오프닝 화면이 뜨고, 이동은 [AppRoutes] 목록을 따른다.
///
/// 동선: 오프닝 → 홈 → 스테이지 → (자동) 순위 → 홈, 홈 ↔ 채팅
class DiveInHoleApp extends StatelessWidget {
  const DiveInHoleApp({super.key, this.initialRoute = AppRoutes.opening});

  /// 테스트에서 특정 화면부터 띄울 때만 바꾼다.
  final String initialRoute;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dive in Hole',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      initialRoute: initialRoute,
      routes: AppRoutes.table,
    );
  }
}
