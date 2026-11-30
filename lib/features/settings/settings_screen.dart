import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/theme/sillage_motion.dart';
import 'package:sillage/data/journal/journal_providers.dart';
import 'package:sillage/features/settings/credits_screen.dart';
import 'package:sillage/l10n/app_localizations.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(l10n.settingsTitle)),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
        children: [
          Text(l10n.settingsPrivacyTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(l10n.settingsPrivacyBody, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 28),
          Divider(color: theme.colorScheme.onSurface.withValues(alpha: 0.08)),
          const SizedBox(height: 24),
          Text(l10n.settingsBackupTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(l10n.settingsBackupBody, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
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
          const SizedBox(height: 28),
          Divider(color: theme.colorScheme.onSurface.withValues(alpha: 0.08)),
          const SizedBox(height: 24),
          Text(l10n.settingsCreditsTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(l10n.settingsCreditsBody, style: theme.textTheme.bodyLarge),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: FilledButton(
              onPressed: () {
                Navigator.of(context).push(
                  SillageMotion.fadeSlideRoute(page: const CreditsScreen()),
                );
              },
              child: Text(l10n.settingsOpenCredits),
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
