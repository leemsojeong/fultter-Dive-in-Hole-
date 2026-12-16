import 'package:material_ui/material_ui.dart';

/// 게임 전체에서 쓰는 색(우주 느낌의 짙은 보라 → 남색, 보랏빛 테두리).
const Color spaceTop = Color(0xFF0B0620);
const Color spaceBottom = Color(0xFF1C1145);
const Color glow = Color(0xFF8E6CFF);

ThemeData buildTheme() {
  return ThemeData(
    brightness: Brightness.dark,
    colorSchemeSeed: glow,
    scaffoldBackgroundColor: spaceTop,
  );
}
