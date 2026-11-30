import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sillage/data/substances/substance_models.dart';
import 'package:sillage/data/substances/substance_repository.dart';

final substanceRepoProvider = Provider<SubstanceRepository>((ref) {
  return SubstanceRepository();
});

class SubstanceQuery extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String value) => state = value;
}

final substanceQueryProvider =
    NotifierProvider<SubstanceQuery, String>(SubstanceQuery.new);

/// Separate query for the journal substance picker so it doesn't fight the
/// Substances tab search field.
class PickerSubstanceQuery extends Notifier<String> {
  @override
  String build() => '';

  void setQuery(String value) => state = value;
}

final pickerSubstanceQueryProvider =
    NotifierProvider<PickerSubstanceQuery, String>(PickerSubstanceQuery.new);

final substanceSearchProvider =
    FutureProvider.autoDispose<List<SubstanceSummary>>((ref) {
  final q = ref.watch(substanceQueryProvider);
  return ref.watch(substanceRepoProvider).search(q);
});

final pickerSubstanceSearchProvider =
    FutureProvider.autoDispose<List<SubstanceSummary>>((ref) {
  final q = ref.watch(pickerSubstanceQueryProvider);
  return ref.watch(substanceRepoProvider).search(q);
});

final substanceCatalogueMetaProvider =
    FutureProvider.autoDispose<SubstanceCatalogue>((ref) {
  return ref.watch(substanceRepoProvider).load();
});
