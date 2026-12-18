import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

/// Displays the Tier Bloom typographic wordmark for light surfaces.
class TierBloomWordmark extends StatelessWidget {
  const TierBloomWordmark({
    super.key,
    this.color = AppColors.textPrimary,
    this.fontSize = 22,
  });

  final Color color;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final base = GoogleFonts.oswald(
      fontSize: fontSize,
      color: color,
      letterSpacing: 0.4,
      height: 1,
    );

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'TI',
            style: base.copyWith(fontWeight: FontWeight.w700),
          ),
          TextSpan(
            text: 'ER ',
            style: base.copyWith(fontWeight: FontWeight.w300),
          ),
          TextSpan(
            text: 'BL',
            style: base.copyWith(fontWeight: FontWeight.w300),
          ),
          TextSpan(
            text: 'OOM',
            style: base.copyWith(fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}
