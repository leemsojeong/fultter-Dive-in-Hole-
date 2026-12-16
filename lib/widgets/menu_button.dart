import 'package:material_ui/material_ui.dart';

/// 화면과 화면을 잇는 큰 버튼(엄지로 누르기 쉬운 높이 56).
class MenuButton extends StatelessWidget {
  const MenuButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.primary = true,
  });

  final String label;
  final VoidCallback onPressed;

  /// true면 꽉 찬 보라 버튼, false면 테두리만 있는 버튼.
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final text = FittedBox(
      fit: BoxFit.scaleDown,
      child: Text(
        label,
        maxLines: 1,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      ),
    );
    const size = Size(240, 56);
    return primary
        ? FilledButton(
            onPressed: onPressed,
            style: FilledButton.styleFrom(minimumSize: size),
            child: text,
          )
        : OutlinedButton(
            onPressed: onPressed,
            style: OutlinedButton.styleFrom(
              minimumSize: size,
              foregroundColor: Colors.white,
              side: const BorderSide(color: Colors.white54),
            ),
            child: text,
          );
  }
}
