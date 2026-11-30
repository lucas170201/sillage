import 'package:material_ui/material_ui.dart';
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
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.appName, style: theme.textTheme.headlineLarge),
              const SizedBox(height: 8),
              Text(l10n.tagline, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 28),
              Expanded(
                child: ListView(
                  children: [
                    _InfoBlock(
                      title: l10n.onboardingTitle,
                      body: l10n.onboardingBody,
                    ),
                    const SizedBox(height: 16),
                    _InfoBlock(
                      title: l10n.onboardingAgeTitle,
                      body: l10n.onboardingAgeBody,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      l10n.onboardingDisclaimer,
                      style: theme.textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    CheckboxListTile(
                      value: _ageConfirmed,
                      onChanged: (v) =>
                          setState(() => _ageConfirmed = v ?? false),
                      controlAffinity: ListTileControlAffinity.leading,
                      contentPadding: EdgeInsets.zero,
                      title: Text(l10n.onboardingAgeConfirm),
                    ),
                  ],
                ),
              ),
              FilledButton(
                onPressed: _ageConfirmed ? widget.onCompleted : null,
                child: Text(l10n.onboardingContinue),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoBlock extends StatelessWidget {
  const _InfoBlock({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(body, style: theme.textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
