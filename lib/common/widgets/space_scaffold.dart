import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../theme.dart';

/// 모든 화면이 함께 쓰는 바탕.
///
/// 배경은 화면 끝(다이내믹 아일랜드·홈 인디케이터 뒤)까지 칠하고,
/// 내용은 SafeArea 안에만 둬서 가려지지 않게 한다.
class SpaceScaffold extends StatelessWidget {
  const SpaceScaffold({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      // 어두운 배경이므로 상태 표시줄(시계·배터리)을 흰색으로.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [spaceTop, spaceBottom],
            ),
          ),
          child: SizedBox.expand(child: SafeArea(child: child)),
        ),
      ),
    );
  }
}

/// 화면 제목. 글자 크기를 키워도 한 줄에 맞게 줄여 준다.
class ScreenTitle extends StatelessWidget {
  const ScreenTitle(this.text, {super.key, this.fontSize = 32});

  final String text;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        text,
        maxLines: 1,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
