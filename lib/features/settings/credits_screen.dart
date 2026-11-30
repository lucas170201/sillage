import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/widgets/sillage_atmosphere.dart';
import 'package:sillage/data/substances/substance_providers.dart';
import 'package:sillage/l10n/app_localizations.dart';

class CreditsScreen extends ConsumerWidget {
  const CreditsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final meta = ref.watch(substanceCatalogueMetaProvider);

    return SillageAtmosphere(
      intensity: 0.9,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(title: Text(l10n.creditsTitle)),
        body: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
          children: [
            Text(l10n.creditsAppTitle, style: theme.textTheme.displayMedium?.copyWith(fontSize: 32)),
            const SizedBox(height: 10),
            Text(l10n.creditsAppBody, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 32),
            Text(l10n.creditsPwTitle, style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(l10n.creditsPwBody, style: theme.textTheme.bodyLarge),
            const SizedBox(height: 14),
            meta.when(
              loading: () => const LinearProgressIndicator(),
              error: (_, _) => Text(
                l10n.substancesAttribution,
                style: theme.textTheme.bodySmall,
              ),
              data: (c) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(c.attribution, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 8),
                  Text(
                    '${c.source} · ${c.license} · v${c.version} · ${c.substances.length} substances',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 16),
                  _LinkRow(
                    label: l10n.creditsPwCopyrights,
                    url: 'https://psychonautwiki.org/wiki/Copyrights',
                  ),
                  const SizedBox(height: 8),
                  _LinkRow(
                    label: l10n.creditsCcBy,
                    url: 'https://creativecommons.org/licenses/by/4.0/',
                  ),
                  const SizedBox(height: 8),
                  _LinkRow(
                    label: l10n.creditsBifrost,
                    url: 'https://api.psychonautwiki.org/',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            Divider(color: theme.colorScheme.onSurface.withValues(alpha: 0.08)),
            const SizedBox(height: 24),
            Text(l10n.creditsDisclaimerTitle, style: theme.textTheme.titleLarge),
            const SizedBox(height: 8),
            Text(l10n.creditsDisclaimerBody, style: theme.textTheme.bodyLarge),
          ],
        ),
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({required this.label, required this.url});

  final String label;
  final String url;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () async {
        await Clipboard.setData(ClipboardData(text: url));
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(AppLocalizations.of(context).creditsLinkCopied)),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: theme.textTheme.titleSmall),
            Text(
              url,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
