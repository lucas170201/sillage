import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/theme/sillage_motion.dart';
import 'package:sillage/data/journal/journal_providers.dart';
import 'package:sillage/features/journal/experience_detail_screen.dart';
import 'package:sillage/features/journal/log_ingestion_screen.dart';
import 'package:sillage/l10n/app_localizations.dart';

class JournalScreen extends ConsumerWidget {
  const JournalScreen({super.key});

  Future<void> _openNew(BuildContext context) async {
    final id = await Navigator.of(context).push<String>(
      SillageMotion.fadeSlideRoute(page: const LogIngestionScreen()),
    );
    if (id == null || !context.mounted) return;
    await Navigator.of(context).push(
      SillageMotion.fadeSlideRoute(
        page: ExperienceDetailScreen(experienceId: id),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final experiences = ref.watch(experiencesProvider);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(l10n.navJournal),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openNew(context),
        icon: const Icon(Icons.add),
        label: Text(l10n.journalAdd),
      ),
      body: experiences.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('$e')),
        data: (items) {
          if (items.isEmpty) {
            return Padding(
              padding: const EdgeInsets.fromLTRB(28, 12, 28, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SillageFadeIn(
                    child: Text(
                      l10n.journalEmptyTitle,
                      style: theme.textTheme.displayMedium?.copyWith(
                        fontSize: 34,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SillageFadeIn(
                    delay: const Duration(milliseconds: 100),
                    child: Text(
                      l10n.journalEmptyBody,
                      style: theme.textTheme.bodyLarge?.copyWith(
                        fontSize: 18,
                        height: 1.45,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  SillageFadeIn(
                    delay: const Duration(milliseconds: 180),
                    child: FilledButton.icon(
                      onPressed: () => _openNew(context),
                      icon: const Icon(Icons.add),
                      label: Text(l10n.journalAdd),
                    ),
                  ),
                ],
              ),
            );
          }
          return ListView.separated(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 110),
            itemCount: items.length,
            separatorBuilder: (_, _) => Divider(
              height: 1,
              color: theme.colorScheme.onSurface.withValues(alpha: 0.07),
            ),
            itemBuilder: (context, index) {
              final item = items[index];
              final e = item.experience;
              final subtitleParts = <String>[
                DateFormat.yMMMd().add_Hm().format(e.startedAt.toLocal()),
                if (item.ingestions.isNotEmpty)
                  l10n.journalIngestionCount(item.ingestions.length),
              ];
              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {
                  Navigator.of(context).push(
                    SillageMotion.fadeSlideRoute(
                      page: ExperienceDetailScreen(experienceId: e.id),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.primaryLabel,
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontSize: 22,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              subtitleParts.join(' · '),
                              style: theme.textTheme.bodyMedium,
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.35,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
