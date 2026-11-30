import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/theme/sillage_motion.dart';
import 'package:sillage/core/theme/sillage_theme.dart';
import 'package:sillage/core/widgets/sillage_atmosphere.dart';
import 'package:sillage/l10n/app_localizations.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onCompleted});

  final VoidCallback onCompleted;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  bool _ageConfirmed = false;
  late final AnimationController _glow;

  @override
  void initState() {
    super.initState();
    _glow = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _glow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final bottom = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: SillageAtmosphere(
        intensity: 1.15,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.fromLTRB(28, 20, 28, 20 + bottom * 0.2),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      const SizedBox(height: 28),
                      SillageFadeIn(
                        child: AnimatedBuilder(
                          animation: _glow,
                          builder: (context, child) {
                            final t = _glow.value;
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: Container(
                                width: 56 + t * 8,
                                height: 56 + t * 8,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(
                                    colors: [
                                      SillageColors.tideGlow.withValues(
                                        alpha: 0.55 + t * 0.2,
                                      ),
                                      SillageColors.tideSoft.withValues(
                                        alpha: 0.15,
                                      ),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                      SillageFadeIn(
                        delay: const Duration(milliseconds: 80),
                        child: Text(
                          l10n.appName,
                          style: theme.textTheme.displayLarge?.copyWith(
                            fontSize: 56,
                            height: 0.98,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      SillageFadeIn(
                        delay: const Duration(milliseconds: 160),
                        child: Text(
                          l10n.tagline,
                          style: theme.textTheme.bodyLarge?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.78,
                            ),
                            fontSize: 19,
                          ),
                        ),
                      ),
                      const SizedBox(height: 36),
                      SillageFadeIn(
                        delay: const Duration(milliseconds: 260),
                        child: Text(
                          l10n.onboardingTitle,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SillageFadeIn(
                        delay: const Duration(milliseconds: 300),
                        child: Text(
                          l10n.onboardingBody,
                          style: theme.textTheme.bodyLarge,
                        ),
                      ),
                      const SizedBox(height: 28),
                      SillageFadeIn(
                        delay: const Duration(milliseconds: 360),
                        child: Text(
                          l10n.onboardingAgeTitle,
                          style: theme.textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(height: 8),
                      SillageFadeIn(
                        delay: const Duration(milliseconds: 400),
                        child: Text(
                          l10n.onboardingAgeBody,
                          style: theme.textTheme.bodyLarge,
                        ),
                      ),
                      const SizedBox(height: 20),
                      SillageFadeIn(
                        delay: const Duration(milliseconds: 460),
                        child: Text(
                          l10n.onboardingDisclaimer,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface.withValues(
                              alpha: 0.7,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      SillageFadeIn(
                        delay: const Duration(milliseconds: 520),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () =>
                              setState(() => _ageConfirmed = !_ageConfirmed),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            child: Row(
                              children: [
                                Checkbox(
                                  value: _ageConfirmed,
                                  onChanged: (v) => setState(
                                    () => _ageConfirmed = v ?? false,
                                  ),
                                ),
                                Expanded(
                                  child: Text(
                                    l10n.onboardingAgeConfirm,
                                    style: theme.textTheme.titleMedium,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SillageFadeIn(
                  delay: const Duration(milliseconds: 600),
                  child: FilledButton(
                    onPressed: _ageConfirmed ? widget.onCompleted : null,
                    child: Text(l10n.onboardingContinue),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
