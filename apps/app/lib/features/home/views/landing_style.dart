import 'package:material_ui/material_ui.dart';

/// Landing page colours, matched by eye to ocsar.bracu.ac.bd (ASSUMPTION, to confirm with
/// OCSAR's brand guide), with a dark-mode set.
class LandingColors {
  const LandingColors._(this.ink, this.accent, this.body, this.panel, this.card, this.line);
  final Color ink, accent, body, panel, card, line;

  static const button = Color(0xFF244E8F);

  static LandingColors of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? const LandingColors._(
          Color(0xFFE6EEFA), Color(0xFF8DB7F0), Color(0xFFB9C6DA),
          Color(0xFF14203A), Color(0xFF17233B), Color(0xFF2A3A5C),
        )
      : const LandingColors._(
          Color(0xFF0B2A5B), Color(0xFF2A5CAA), Color(0xFF3D5170),
          Color(0xFFF2F6FC), Colors.white, Color(0xFFDDE5F1),
        );
}
