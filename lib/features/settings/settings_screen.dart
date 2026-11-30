import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/data/journal/journal_providers.dart';
import 'package:sillage/features/settings/credits_screen.dart';
import 'package:sillage/l10n/app_localizations.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          _Section(
            title: l10n.settingsPrivacyTitle,
            body: l10n.settingsPrivacyBody,
          ),
          const SizedBox(height: 12),
          _Section(
            title: l10n.settingsBackupTitle,
            body: l10n.settingsBackupBody,
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.tonal(
                  onPressed: () => _exportJson(context, ref),
                  child: Text(l10n.settingsExport),
                ),
                OutlinedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.comingSoon)),
                    );
                  },
                  child: Text(l10n.settingsImport),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _Section(
            title: l10n.settingsCreditsTitle,
            body: l10n.settingsCreditsBody,
            child: Align(
              alignment: Alignment.centerLeft,
              child: FilledButton.tonal(
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const CreditsScreen(),
                    ),
                  );
                },
                child: Text(l10n.settingsOpenCredits),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _exportJson(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final db = ref.read(journalDatabaseProvider);
    final map = await db.exportJournalMap(appVersion: '0.1.0');
    final pretty = const JsonEncoder.withIndent('  ').convert(map);
    await Clipboard.setData(ClipboardData(text: pretty));
    if (!context.mounted) return;
    final expCount = map['experiences'] is List
        ? (map['experiences'] as List).length
        : 0;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${l10n.settingsExport}: clipboard ($expCount exp.)'),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({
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
