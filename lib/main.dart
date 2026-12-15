import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// 게임 시작 화면의 배경색(우주 느낌의 짙은 보라 → 남색).
const Color _spaceTop = Color(0xFF0B0620);
const Color _spaceBottom = Color(0xFF1C1145);
const Color _glow = Color(0xFF8E6CFF);

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // 세로 화면으로 고정한다. (iOS는 Info.plist에서도 세로만 허용)
  SystemChrome.setPreferredOrientations(const [DeviceOrientation.portraitUp]);
  runApp(const HelloWorldApp());
}

class HelloWorldApp extends StatelessWidget {
  const HelloWorldApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dive in Hole',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorSchemeSeed: _glow,
        scaffoldBackgroundColor: _spaceTop,
      ),
      home: const StartScreen(),
    );
  }
}

/// 헬로 월드 시작 화면.
///
/// 배경은 화면 끝(다이내믹 아일랜드·홈 인디케이터 뒤)까지 칠하고,
/// 글자와 그림은 SafeArea 안에만 둬서 가려지지 않게 한다.
class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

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
              colors: [_spaceTop, _spaceBottom],
            ),
          ),
          child: SizedBox.expand(
            child: SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // 구멍 크기는 화면 너비의 60%, 높이의 40% 중 작은 값.
                  final holeSize = math.min(
                    constraints.maxWidth * 0.6,
                    constraints.maxHeight * 0.4,
                  );
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Hole(size: holeSize),
                          const SizedBox(height: 40),
                          // 글자 크기를 키워도 한 줄에 맞게 줄여 준다.
                          const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'Hello, World!',
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 40,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              'DIVE IN HOLE',
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white70,
                                letterSpacing: 4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// 가운데의 검은 구멍(블랙홀) 그림. 게임 로직은 없고 장식만 한다.
class Hole extends StatelessWidget {
  const Hole({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [Colors.black, Colors.black, Color(0xFF2A1A66), _glow],
          stops: [0.0, 0.55, 0.85, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: _glow.withValues(alpha: 0.45),
            blurRadius: size * 0.25,
            spreadRadius: size * 0.02,
          ),
        ],
      ),
    );
  }
}
