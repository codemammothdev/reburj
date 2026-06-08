import 'package:flutter/widgets.dart';

/// SF Pixelate text — the game's only font. Uppercase-only glyph set, rendered
/// crisply (no anti-alias smoothing growth) to preserve the pixel look.
class PixelText extends StatelessWidget {
  const PixelText(
    this.text, {
    super.key,
    this.size = 20.0,
    this.color = const Color(0xFF000000),
    this.align = TextAlign.center,
  });

  final String text;
  final double size;
  final Color color;
  final TextAlign align;

  static TextStyle style({double size = 20.0, Color color = const Color(0xFF000000)}) {
    return TextStyle(
      fontFamily: 'SFPixelate',
      fontSize: size,
      color: color,
      height: 1.0,
      letterSpacing: 0.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      textAlign: align,
      style: style(size: size, color: color),
    );
  }
}
