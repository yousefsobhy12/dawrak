import 'package:material_ui/material_ui.dart';

/// The Dawrak logo: the natural Noto Kufi Arabic «د» glyph on a
/// deep-green tile with the small amber 12-o'clock tick. The glyph is
/// never mirrored, in either text direction.
class DawrakLogo extends StatelessWidget {
  const DawrakLogo({super.key, this.size = 72});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.24),
      child: Image.asset(
        'assets/images/logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        // The logo must keep its natural orientation in RTL too.
        matchTextDirection: false,
      ),
    );
  }
}
