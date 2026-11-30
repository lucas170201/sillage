import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/widgets/sillage_atmosphere.dart';
import 'package:sillage/data/substances/substance_models.dart';
import 'package:sillage/data/substances/substance_providers.dart';
import 'package:sillage/l10n/app_localizations.dart';

/// Full-screen substance picker wired to the offline PW catalogue.
Future<SubstanceSummary?> showSubstancePicker(BuildContext context) {
  return Navigator.of(context).push<SubstanceSummary>(
    MaterialPageRoute(
      fullscreenDialog: true,
      builder: (_) => const SubstancePickerSheet(),
    ),
  );
}

class SubstancePickerSheet extends ConsumerStatefulWidget {
  const SubstancePickerSheet({super.key});

  @override
  ConsumerState<SubstancePickerSheet> createState() =>
      _SubstancePickerSheetState();
}

class _SubstancePickerSheetState extends ConsumerState<SubstancePickerSheet> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(pickerSubstanceQueryProvider.notifier).setQuery('');
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final results = ref.watch(pickerSubstanceSearchProvider);

    return SillageAtmosphere(
      intensity: 0.85,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(l10n.journalPickSubstance),
          leading: IconButton(
            icon: const Icon(Icons.close),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
              child: TextField(
                controller: _controller,
                autofocus: true,
                decoration: InputDecoration(
                  hintText: l10n.substancesSearch,
                  prefixIcon: const Icon(Icons.search),
                ),
                onChanged: (v) =>
                    ref.read(pickerSubstanceQueryProvider.notifier).setQuery(v),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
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
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => Divider(
                      height: 1,
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.07),
                    ),
                    itemBuilder: (context, index) {
                      final s = items[index];
                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => Navigator.of(context).pop(s),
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
                                    const SizedBox(height: 4),
                                    Text(
                                      [
                                        if (s.classes.isNotEmpty)
                                          s.classes.take(2).join(', '),
                                        if (s.commonNames.isNotEmpty)
                                          s.commonNames.take(2).join(', '),
                                      ].where((e) => e.isNotEmpty).join(' · '),
                                      style: theme.textTheme.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                Icons.check_circle_outline,
                                color: theme.colorScheme.primary.withValues(
                                  alpha: 0.7,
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
            ),
          ],
        ),
      ),
    );
  }
}
