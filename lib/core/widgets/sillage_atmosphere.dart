import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/theme/sillage_theme.dart';

/// Soft tide washes — atmosphere without flat single-color backgrounds.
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
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? [
                      Color.lerp(
                            base,
                            const Color(0xFF16352C),
                            0.55 * intensity,
                          ) ??
                          base,
                      base,
                      Color.lerp(
                            base,
                            const Color(0xFF1A2830),
                            0.4 * intensity,
                          ) ??
                          base,
                    ]
                  : [
                      Color.lerp(
                            base,
                            SillageColors.tideWash,
                            0.9 * intensity,
                          ) ??
                          base,
                      base,
                      Color.lerp(
                            base,
                            SillageColors.fog,
                            0.75 * intensity,
                          ) ??
                          base,
                    ],
            ),
          ),
        ),
        Positioned(
          top: -80,
          right: -40,
          child: IgnorePointer(
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    (isDark ? SillageColors.tideGlowDark : SillageColors.tideGlow)
                        .withValues(alpha: 0.55 * intensity),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: -60,
          left: -30,
          child: IgnorePointer(
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    (isDark
                            ? const Color(0xFF243840)
                            : SillageColors.fogDeep)
                        .withValues(alpha: 0.45 * intensity),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}
