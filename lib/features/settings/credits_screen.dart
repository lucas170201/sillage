import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/data/substances/substance_providers.dart';
import 'package:sillage/l10n/app_localizations.dart';

class CreditsScreen extends ConsumerWidget {
  const CreditsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final meta = ref.watch(substanceCatalogueMetaProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.creditsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _Card(
            title: l10n.creditsAppTitle,
            body: l10n.creditsAppBody,
          ),
          const SizedBox(height: 12),
          _Card(
            title: l10n.creditsPwTitle,
            body: l10n.creditsPwBody,
            child: meta.when(
              loading: () => const LinearProgressIndicator(),
              error: (_, _) => Text(
                l10n.substancesAttribution,
                style: theme.textTheme.bodySmall,
              ),
              data: (c) => Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    c.attribution,
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${c.source} · ${c.license} · v${c.version} · ${c.substances.length} substances',
                    style: theme.textTheme.bodySmall,
                  ),
                  const SizedBox(height: 12),
                  _LinkRow(
                    label: l10n.creditsPwCopyrights,
                    url: 'https://psychonautwiki.org/wiki/Copyrights',
                  ),
                  const SizedBox(height: 6),
                  _LinkRow(
                    label: l10n.creditsCcBy,
                    url: 'https://creativecommons.org/licenses/by/4.0/',
                  ),
                  const SizedBox(height: 6),
                  _LinkRow(
                    label: l10n.creditsBifrost,
                    url: 'https://api.psychonautwiki.org/',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          _Card(
            title: l10n.creditsDisclaimerTitle,
            body: l10n.creditsDisclaimerBody,
          ),
        ],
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

class _Card extends StatelessWidget {
  const _Card({
    required this.title,
    required this.body,
    this.child,
  });

  final String title;
  final String body;
  final Widget? child;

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
            if (child != null) ...[
              const SizedBox(height: 12),
              child!,
            ],
          ],
        ),
      ),
    );
  }
}
