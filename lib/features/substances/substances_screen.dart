import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/data/substances/substance_models.dart';
import 'package:sillage/data/substances/substance_repository.dart';
import 'package:sillage/l10n/app_localizations.dart';

final _substanceRepoProvider = Provider((ref) => SubstanceRepository());

class SubstanceQuery extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String value) => state = value;
}

final substanceQueryProvider =
    NotifierProvider<SubstanceQuery, String>(SubstanceQuery.new);

final _substanceSearchProvider =
    FutureProvider.autoDispose<List<SubstanceSummary>>((ref) {
  final q = ref.watch(substanceQueryProvider);
  return ref.watch(_substanceRepoProvider).search(q);
});

class SubstancesScreen extends ConsumerWidget {
  const SubstancesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final results = ref.watch(_substanceSearchProvider);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.substancesTitle)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: l10n.substancesSearch,
                prefixIcon: const Icon(Icons.search),
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (v) =>
                  ref.read(substanceQueryProvider.notifier).setQuery(v),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                l10n.substancesAttribution,
                style: theme.textTheme.bodySmall,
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
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                  itemCount: items.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final s = items[index];
                    return ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      tileColor: theme.cardTheme.color,
                      title: Text(s.name),
                      subtitle: Text(
                        [
                          if (s.classes.isNotEmpty) s.classes.join(', '),
                          if (s.commonNames.isNotEmpty)
                            s.commonNames.take(3).join(', '),
                        ].where((e) => e.isNotEmpty).join(' · '),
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
