import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/widgets/sillage_atmosphere.dart';
import 'package:sillage/l10n/app_localizations.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.onCompleted});

  final VoidCallback onCompleted;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  bool _ageConfirmed = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      body: SillageAtmosphere(
        intensity: 0.6,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(28, 36, 28, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    children: [
                      Text(
                        l10n.appName,
                        style: theme.textTheme.displayLarge?.copyWith(
                          fontSize: 48,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.tagline,
                        style: theme.textTheme.bodyLarge?.copyWith(fontSize: 18),
                      ),
                      const SizedBox(height: 32),
                      Text(
                        l10n.onboardingTitle,
                        style: theme.textTheme.titleLarge,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.onboardingBody,
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 24),
                      Text(
                        l10n.onboardingAgeBody,
                        style: theme.textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        l10n.onboardingDisclaimer,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.65,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () =>
                            setState(() => _ageConfirmed = !_ageConfirmed),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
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
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontSize: 18,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 56,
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
