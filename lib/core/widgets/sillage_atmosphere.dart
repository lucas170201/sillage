import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/theme/sillage_theme.dart';

/// Very light wash — calm, not decorative.
class SillageAtmosphere extends StatelessWidget {
  const SillageAtmosphere({
    super.key,
    required this.child,
    this.intensity = 1,
  });

  final Widget child;
  final double intensity;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final base = Theme.of(context).colorScheme.surface;

    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(color: base),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? [
                      Color.lerp(base, const Color(0xFF15241F), 0.35 * intensity) ??
                          base,
                      base,
                    ]
                  : [
                      Color.lerp(base, SillageColors.tideWash, 0.45 * intensity) ??
                          base,
                      base,
                    ],
            ),
          ),
        ),
        child,
      ],
    );
  }
}
