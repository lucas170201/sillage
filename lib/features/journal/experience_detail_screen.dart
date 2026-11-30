import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/data/journal/journal_database.dart';
import 'package:sillage/data/journal/journal_providers.dart';
import 'package:sillage/features/journal/log_ingestion_screen.dart';
import 'package:sillage/l10n/app_localizations.dart';

class ExperienceDetailScreen extends ConsumerWidget {
  const ExperienceDetailScreen({super.key, required this.experienceId});

  final String experienceId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final experienceAsync = ref.watch(experienceProvider(experienceId));
    final ingestionsAsync = ref.watch(ingestionsProvider(experienceId));

    return experienceAsync.when(
      loading: () => Scaffold(
        appBar: AppBar(title: Text(l10n.navJournal)),
        body: const Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        appBar: AppBar(title: Text(l10n.navJournal)),
        body: Center(child: Text('$e')),
      ),
      data: (experience) {
        if (experience == null) {
          return Scaffold(
            appBar: AppBar(title: Text(l10n.navJournal)),
            body: Center(child: Text(l10n.journalMissingExperience)),
          );
        }

        final title = experience.title.trim().isEmpty
            ? l10n.navJournal
            : experience.title.trim();

        return Scaffold(
          appBar: AppBar(
            title: Text(title),
            actions: [
              IconButton(
                tooltip: l10n.journalEdit,
                onPressed: () => _editMeta(context, ref, experience),
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: l10n.journalDelete,
                onPressed: () => _confirmDelete(context, ref),
                icon: const Icon(Icons.delete_outline),
              ),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => LogIngestionScreen(
                    experienceId: experienceId,
                  ),
                ),
              );
            },
            icon: const Icon(Icons.add),
            label: Text(l10n.journalAddIngestion),
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
            children: [
              Text(
                DateFormat.yMMMEd().add_Hm().format(experience.startedAt.toLocal()),
                style: theme.textTheme.bodyMedium,
              ),
              if (experience.notes.trim().isNotEmpty) ...[
                const SizedBox(height: 12),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: theme.cardTheme.color,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Text(
                      experience.notes,
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 20),
              Text(
                l10n.journalIngestions,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              ingestionsAsync.when(
                loading: () => const Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(child: CircularProgressIndicator()),
                ),
                error: (e, _) => Text('$e'),
                data: (items) {
                  if (items.isEmpty) {
                    return Text(
                      l10n.journalNoIngestions,
                      style: theme.textTheme.bodyMedium,
                    );
                  }
                  return Column(
                    children: [
                      for (final item in items) ...[
                        _IngestionTile(
                          ingestion: item,
                          onDelete: () => _deleteIngestion(context, ref, item),
                        ),
                        const SizedBox(height: 8),
                      ],
                    ],
                  );
                },
              ),
              const SizedBox(height: 16),
              Text(
                l10n.journalDetailDisclaimer,
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _editMeta(
    BuildContext context,
    WidgetRef ref,
    Experience experience,
  ) async {
    final l10n = AppLocalizations.of(context);
    final titleController = TextEditingController(text: experience.title);
    final notesController = TextEditingController(text: experience.notes);
    final saved = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(l10n.journalEdit),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(labelText: l10n.journalTitle),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: notesController,
                minLines: 2,
                maxLines: 4,
                decoration: InputDecoration(labelText: l10n.journalNotes),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.journalCancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l10n.journalSave),
            ),
          ],
        );
      },
    );
    if (saved != true) {
      titleController.dispose();
      notesController.dispose();
      return;
    }
    await ref.read(journalDatabaseProvider).updateExperienceMeta(
          id: experience.id,
          title: titleController.text.trim(),
          notes: notesController.text.trim(),
        );
    titleController.dispose();
    notesController.dispose();
  }

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.journalDelete),
        content: Text(l10n.journalDeleteConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.journalCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.journalDelete),
          ),
        ],
      ),
    );
    if (ok != true || !context.mounted) return;
    await ref.read(journalDatabaseProvider).deleteExperienceById(experienceId);
    if (!context.mounted) return;
    Navigator.of(context).pop();
  }

  Future<void> _deleteIngestion(
    BuildContext context,
    WidgetRef ref,
    Ingestion ingestion,
  ) async {
    final l10n = AppLocalizations.of(context);
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.journalDeleteIngestion),
        content: Text(l10n.journalDeleteIngestionConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(l10n.journalCancel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n.journalDelete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(journalDatabaseProvider).deleteIngestionById(ingestion.id);
  }
}

class _IngestionTile extends StatelessWidget {
  const _IngestionTile({
    required this.ingestion,
    required this.onDelete,
  });

  final Ingestion ingestion;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dose = ingestion.dose == null
        ? '—'
        : '${_fmt(ingestion.dose!)}${ingestion.doseUnit == null ? '' : ' ${ingestion.doseUnit}'}';
    final time = DateFormat.Hm().format(ingestion.takenAt.toLocal());

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.cardTheme.color,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.06),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ingestion.substanceName,
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$dose · ${ingestion.route} · $time',
                    style: theme.textTheme.bodyMedium,
                  ),
                  if (ingestion.notes.trim().isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      ingestion.notes,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
            IconButton(
              onPressed: onDelete,
              icon: const Icon(Icons.close),
            ),
          ],
        ),
      ),
    );
  }

  static String _fmt(double v) {
    if (v == v.roundToDouble()) return v.toInt().toString();
    return v.toString();
  }
}
