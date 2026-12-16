import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// 검은 구멍 그림. 가운데는 까맣고 가장자리로 갈수록 보랏빛으로 빛난다.
class Hole extends StatelessWidget {
  const Hole({super.key, required this.size});

  /// 지름(논리 픽셀).
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [Colors.black, Colors.black, Color(0xFF2A1A66), glow],
          stops: [0.0, 0.55, 0.85, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: glow.withValues(alpha: 0.45),
            blurRadius: size * 0.25,
            spreadRadius: size * 0.02,
          ),
        ],
      ),
    );
  }
}
