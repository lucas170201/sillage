import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/data/journal/journal_providers.dart';
import 'package:sillage/features/journal/experience_detail_screen.dart';
import 'package:sillage/features/journal/log_ingestion_screen.dart';
import 'package:sillage/l10n/app_localizations.dart';

class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final experiences = ref.watch(experiencesProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.navJournal)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final id = await Navigator.of(context).push<String>(
            MaterialPageRoute(
              builder: (_) => const LogIngestionScreen(),
            ),
          );
          if (id == null || !context.mounted) return;
          await Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => ExperienceDetailScreen(experienceId: id),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: Text(l10n.journalAdd),
      ),
      body: experiences.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (items) {
          if (items.isEmpty) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.journalEmptyTitle,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    l10n.journalEmptyBody,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 24),
                  FilledButton.icon(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const LogIngestionScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: Text(l10n.journalAdd),
                  ),
                ],
              ),
            );
          }
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final item = items[index];
              final e = item.experience;
              final subtitleParts = <String>[
                DateFormat.yMMMd().add_Hm().format(e.startedAt.toLocal()),
                if (item.ingestions.isNotEmpty)
                  l10n.journalIngestionCount(item.ingestions.length),
              ];
              return ListTile(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                tileColor: theme.cardTheme.color,
                title: Text(item.primaryLabel),
                subtitle: Text(subtitleParts.join(' · ')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          ExperienceDetailScreen(experienceId: e.id),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
