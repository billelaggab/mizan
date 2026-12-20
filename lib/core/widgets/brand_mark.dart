import 'package:material_ui/material_ui.dart';

/// Square brand mark with the balance glyph.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: <Color>[Color(0xFF0A5F47), Color(0xFF12886A)],
        ),
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      child: Icon(
        Icons.balance_rounded,
        size: size * 0.56,
        color: Colors.white,
      ),
    );
  }
}
