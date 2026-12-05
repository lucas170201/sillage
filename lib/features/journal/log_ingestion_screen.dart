import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/widgets/sillage_atmosphere.dart';
import 'package:sillage/data/journal/journal_providers.dart';
import 'package:sillage/data/substances/substance_models.dart';
import 'package:sillage/data/substances/substance_providers.dart';
import 'package:sillage/features/journal/route_options.dart';
import 'package:sillage/features/journal/substance_picker_sheet.dart';
import 'package:sillage/l10n/app_localizations.dart';

/// Fast log: pick substance → Save (defaults). Options stay collapsed.
class LogIngestionScreen extends ConsumerStatefulWidget {
  const LogIngestionScreen({
    super.key,
    this.experienceId,
    this.initialSubstance,
    this.openPickerOnStart = false,
  });

  final String? experienceId;
  final SubstanceSummary? initialSubstance;

  /// When true (new experience from FAB), open the picker immediately.
  final bool openPickerOnStart;

  @override
  ConsumerState<LogIngestionScreen> createState() => _LogIngestionScreenState();
}

class _LogIngestionScreenState extends ConsumerState<LogIngestionScreen> {
  SubstanceSummary? _substance;
  SubstanceDetail? _detail;
  String _route = 'oral';
  String _unit = 'mg';
  DateTime _takenAt = DateTime.now();
  final _doseController = TextEditingController();
  final _notesController = TextEditingController();
  bool _saving = false;
  bool _showOptions = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    if (widget.initialSubstance != null) {
      _substance = widget.initialSubstance;
      WidgetsBinding.instance.addPostFrameCallback((_) => _loadDetail());
    } else if (widget.openPickerOnStart) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _pickSubstance());
    }
  }

  @override
  void dispose() {
    _doseController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _loadDetail() async {
    final s = _substance;
    if (s == null) return;
    final detail = await ref.read(substanceRepoProvider).byId(s.id);
    if (!mounted) return;
    setState(() {
      _detail = detail;
      final roas = detail?.roas ?? const <RouteOfAdministration>[];
      if (roas.isNotEmpty) {
        _route = roas.first.name;
        final units = roas.first.dose?.units;
        if (units != null && units.trim().isNotEmpty) {
          _unit = units.trim();
        }
      }
    });
  }

  Future<void> _pickSubstance() async {
    final picked = await showSubstancePicker(context);
    if (!mounted) return;
    if (picked == null) {
      if (widget.openPickerOnStart && _substance == null) {
        Navigator.of(context).pop();
      }
      return;
    }
    setState(() {
      _substance = picked;
      _detail = null;
      _error = null;
    });
    await _loadDetail();
  }

  List<String> get _routes {
    final fromDetail = _detail?.roas.map((r) => r.name).toList() ?? const [];
    if (fromDetail.isEmpty) return kFallbackRoutes;
    final merged = [...fromDetail];
    for (final r in kFallbackRoutes) {
      if (!merged.contains(r)) merged.add(r);
    }
    return merged;
  }

  List<String> get _units {
    final fromRoa = _detail?.roas
        .map((r) => r.dose?.units?.trim())
        .whereType<String>()
        .where((u) => u.isNotEmpty)
        .toSet()
        .toList();
    final units = <String>[...kCommonDoseUnits];
    for (final u in fromRoa ?? const <String>[]) {
      if (!units.contains(u)) units.insert(0, u);
    }
    return units;
  }

  Future<void> _pickDateTime() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _takenAt,
      firstDate: DateTime(2000),
      lastDate: DateTime.now().add(const Duration(days: 1)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_takenAt),
    );
    if (time == null || !mounted) return;
    setState(() {
      _takenAt = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
    });
  }

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final substance = _substance;
    if (substance == null) {
      setState(() => _error = l10n.journalNeedSubstance);
      return;
    }

    final doseRaw = _doseController.text.trim().replaceAll(',', '.');
    double? dose;
    if (doseRaw.isNotEmpty) {
      dose = double.tryParse(doseRaw);
      if (dose == null) {
        setState(() => _error = l10n.journalInvalidDose);
        return;
      }
    }

    setState(() {
      _saving = true;
      _error = null;
    });

    try {
      final db = ref.read(journalDatabaseProvider);
      final notes = _notesController.text.trim();
      if (widget.experienceId == null) {
        final id = await db.createExperienceWithIngestion(
          substanceId: substance.id,
          substanceName: substance.name,
          route: _route,
          dose: dose,
          doseUnit: dose == null ? null : _unit,
          takenAt: _takenAt,
          notes: notes,
        );
        if (!mounted) return;
        Navigator.of(context).pop(id);
      } else {
        await db.addIngestion(
          experienceId: widget.experienceId!,
          substanceId: substance.id,
          substanceName: substance.name,
          route: _route,
          dose: dose,
          doseUnit: dose == null ? null : _unit,
          takenAt: _takenAt,
          notes: notes,
        );
        if (!mounted) return;
        Navigator.of(context).pop(widget.experienceId);
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = '$e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final isNew = widget.experienceId == null;
    final timeLabel = DateFormat.Hm().format(_takenAt);
    final summary = [
      _route,
      timeLabel,
      if (_doseController.text.trim().isNotEmpty)
        '${_doseController.text.trim()} $_unit',
    ].join(' · ');

    return SillageAtmosphere(
      intensity: 0.45,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(isNew ? l10n.journalAdd : l10n.journalAddIngestion),
        ),
        body: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 120),
          children: [
            Text(
              l10n.journalSubstance,
              style: theme.textTheme.titleMedium,
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 64,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  side: BorderSide(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.12),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: _saving ? null : _pickSubstance,
                child: Row(
                  children: [
                    Icon(
                      Icons.science_outlined,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        _substance?.name ?? l10n.journalPickSubstance,
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontSize: 20,
                          color: _substance == null
                              ? theme.colorScheme.onSurface.withValues(
                                  alpha: 0.45,
                                )
                              : null,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right),
                  ],
                ),
              ),
            ),
            if (_substance != null) ...[
              const SizedBox(height: 16),
              Text(
                summary,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.journalDoseReferenceOnly,
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: _saving
                    ? null
                    : () => setState(() => _showOptions = !_showOptions),
                child: Text(
                  _showOptions ? l10n.journalHideOptions : l10n.journalMoreOptions,
                ),
              ),
            ],
            if (_showOptions && _substance != null) ...[
              const SizedBox(height: 8),
              Text(l10n.journalRoute, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final route in _routes.take(8))
                    ChoiceChip(
                      label: Text(route),
                      selected: _route == route,
                      onSelected: _saving
                          ? null
                          : (_) => setState(() {
                                _route = route;
                                final match = _detail?.roas
                                    .where((r) => r.name == route)
                                    .toList();
                                final units = match != null && match.isNotEmpty
                                    ? match.first.dose?.units
                                    : null;
                                if (units != null && units.trim().isNotEmpty) {
                                  _unit = units.trim();
                                }
                              }),
                    ),
                ],
              ),
              const SizedBox(height: 20),
              Text(l10n.journalDose, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: _doseController,
                      enabled: !_saving,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(hintText: l10n.journalDoseHint),
                      onChanged: (_) => setState(() {}),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      // ignore: deprecated_member_use
                      value: _units.contains(_unit) ? _unit : _units.first,
                      items: [
                        for (final u in _units)
                          DropdownMenuItem(value: u, child: Text(u)),
                      ],
                      onChanged: _saving
                          ? null
                          : (v) {
                              if (v != null) setState(() => _unit = v);
                            },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(l10n.journalTime, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerLeft,
                child: FilledButton.tonalIcon(
                  onPressed: _saving ? null : _pickDateTime,
                  icon: const Icon(Icons.schedule),
                  label: Text(DateFormat.yMMMd().add_Hm().format(_takenAt)),
                ),
              ),
              const SizedBox(height: 20),
              Text(l10n.journalNotes, style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              TextField(
                controller: _notesController,
                enabled: !_saving,
                minLines: 2,
                maxLines: 4,
                decoration: InputDecoration(hintText: l10n.journalNotesHint),
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 16),
              Text(
                _error!,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.error,
                ),
              ),
            ],
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
            child: SizedBox(
              height: 56,
              child: FilledButton(
                onPressed: _saving || _substance == null ? null : _save,
                child: _saving
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : Text(l10n.journalSave),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
