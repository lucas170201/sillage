import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/theme/sillage_motion.dart';
import 'package:sillage/data/substances/substance_providers.dart';
import 'package:sillage/features/substances/substance_detail_screen.dart';
import 'package:sillage/l10n/app_localizations.dart';

class SubstancesScreen extends ConsumerWidget {
  const SubstancesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final results = ref.watch(substanceSearchProvider);
    final meta = ref.watch(substanceCatalogueMetaProvider);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(l10n.substancesTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: l10n.substancesSearch,
                prefixIcon: const Icon(Icons.search),
              ),
              onChanged: (v) =>
                  ref.read(substanceQueryProvider.notifier).setQuery(v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Align(
              alignment: Alignment.centerLeft,
              child: meta.when(
                loading: () => Text(
                  l10n.substancesAttribution,
                  style: theme.textTheme.bodySmall,
                ),
                error: (_, _) => Text(
                  l10n.substancesAttribution,
                  style: theme.textTheme.bodySmall,
                ),
                data: (c) => Text(
                  '${l10n.substancesAttribution} · ${c.substances.length} · v${c.version}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.62),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: results.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Center(child: Text('$e')),
              data: (items) {
                if (items.isEmpty) {
                  return Center(child: Text(l10n.substancesEmpty));
                }
                return ListView.separated(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => Divider(
                    height: 1,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.07),
                  ),
                  itemBuilder: (context, index) {
                    final s = items[index];
                    final subtitle = [
                      if (s.classes.isNotEmpty) s.classes.take(2).join(', '),
                      if (s.commonNames.isNotEmpty)
                        s.commonNames.take(2).join(', '),
                    ].where((e) => e.isNotEmpty).join(' · ');
                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () async {
                        final detail =
                            await ref.read(substanceRepoProvider).byId(s.id);
                        if (detail == null || !context.mounted) return;
                        await Navigator.of(context).push(
                          SillageMotion.fadeSlideRoute(
                            page: SubstanceDetailScreen(substance: detail),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    s.name,
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontSize: 18),
                                  ),
                                  if (subtitle.isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      subtitle,
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right,
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.35),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
