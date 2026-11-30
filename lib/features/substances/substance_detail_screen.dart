import 'package:material_ui/material_ui.dart';
import 'package:sillage/core/widgets/sillage_atmosphere.dart';
import 'package:sillage/data/substances/substance_models.dart';
import 'package:sillage/l10n/app_localizations.dart';

class SubstanceDetailScreen extends StatelessWidget {
  const SubstanceDetailScreen({super.key, required this.substance});

  final SubstanceDetail substance;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return SillageAtmosphere(
      intensity: 0.8,
      child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(title: Text(substance.name)),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 40),
        children: [
          if (substance.classes.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final c in substance.classes)
                  Chip(label: Text(c), visualDensity: VisualDensity.compact),
              ],
            ),
          if (substance.commonNames.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              '${l10n.substanceAlsoKnownAs}: ${substance.commonNames.take(8).join(', ')}',
              style: theme.textTheme.bodyMedium,
            ),
          ],
          const SizedBox(height: 12),
          _Callout(text: l10n.substanceDetailDisclaimer),
          if ((substance.summary ?? '').isNotEmpty) ...[
            const SizedBox(height: 16),
            _Section(
              title: l10n.substanceSectionSummary,
              child: Text(substance.summary!, style: theme.textTheme.bodyLarge),
            ),
          ],
          const SizedBox(height: 16),
          _Section(
            title: l10n.substanceSectionInteractions,
            child: substance.interactions.isEmpty
                ? Text(l10n.substanceNoData)
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _InteractionBlock(
                        label: l10n.substanceDangerous,
                        items: substance.interactions.dangerous,
                        color: theme.colorScheme.error,
                      ),
                      _InteractionBlock(
                        label: l10n.substanceUnsafe,
                        items: substance.interactions.unsafe,
                        color: const Color(0xFF8A5A2B),
                      ),
                      _InteractionBlock(
                        label: l10n.substanceUncertain,
                        items: substance.interactions.uncertain,
                        color: theme.colorScheme.secondary,
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: 16),
          _Section(
            title: l10n.substanceSectionRoutes,
            child: substance.roas.isEmpty
                ? Text(l10n.substanceNoData)
                : Column(
                    children: [
                      for (final roa in substance.roas) ...[
                        _RoaCard(roa: roa, l10n: l10n),
                        const SizedBox(height: 10),
                      ],
                    ],
                  ),
          ),
          if (substance.tolerance != null) ...[
            const SizedBox(height: 8),
            _Section(
              title: l10n.substanceSectionTolerance,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (substance.tolerance!.full != null)
                    Text(substance.tolerance!.full!),
                  if (substance.tolerance!.half != null) ...[
                    const SizedBox(height: 6),
                    Text(substance.tolerance!.half!),
                  ],
                  if (substance.tolerance!.zero != null) ...[
                    const SizedBox(height: 6),
                    Text(substance.tolerance!.zero!),
                  ],
                ],
              ),
            ),
          ],
          if (substance.effects.isNotEmpty) ...[
            const SizedBox(height: 16),
            _Section(
              title: l10n.substanceSectionEffects,
              child: Text(substance.effects.take(40).join(' · ')),
            ),
          ],
          const SizedBox(height: 20),
          Text(
            l10n.substancesAttribution,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    ),
    );
  }
}

class _Callout extends StatelessWidget {
  const _Callout({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Text(text, style: theme.textTheme.bodyMedium),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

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
            const SizedBox(height: 10),
            child,
          ],
        ),
      ),
    );
  }
}

class _InteractionBlock extends StatelessWidget {
  const _InteractionBlock({
    required this.label,
    required this.items,
    required this.color,
  });

  final String label;
  final List<String> items;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) return const SizedBox.shrink();
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: theme.textTheme.titleMedium?.copyWith(color: color),
          ),
          const SizedBox(height: 4),
          Text(items.join(', ')),
        ],
      ),
    );
  }
}

class _RoaCard extends StatelessWidget {
  const _RoaCard({required this.roa, required this.l10n});

  final RouteOfAdministration roa;
  final AppLocalizations l10n;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final dose = roa.dose;
    final duration = roa.duration;
    final units = dose?.units;

    String doseLine(String label, String value) {
      if (value == '—') return '$label: —';
      return units == null || units.isEmpty
          ? '$label: $value'
          : '$label: $value $units';
    }

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: theme.colorScheme.onSurface.withValues(alpha: 0.08),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(roa.name, style: theme.textTheme.titleMedium),
            if (dose != null) ...[
              const SizedBox(height: 8),
              Text(l10n.substanceSectionDose, style: theme.textTheme.labelLarge),
              const SizedBox(height: 4),
              if (dose.threshold != null)
                Text(
                  doseLine(
                    l10n.substanceThreshold,
                    DoseRange(min: dose.threshold).format(),
                  ),
                ),
              if (dose.light != null)
                Text(doseLine(l10n.substanceLight, dose.light!.format())),
              if (dose.common != null)
                Text(doseLine(l10n.substanceCommon, dose.common!.format())),
              if (dose.strong != null)
                Text(doseLine(l10n.substanceStrong, dose.strong!.format())),
              if (dose.heavy != null)
                Text(
                  doseLine(
                    l10n.substanceHeavy,
                    DoseRange(min: dose.heavy).format(),
                  ),
                ),
            ],
            if (duration != null) ...[
              const SizedBox(height: 8),
              Text(
                l10n.substanceSectionDuration,
                style: theme.textTheme.labelLarge,
              ),
              const SizedBox(height: 4),
              if (duration.onset != null)
                Text('${l10n.substanceOnset}: ${duration.onset!.format()}'),
              if (duration.comeup != null)
                Text('${l10n.substanceComeup}: ${duration.comeup!.format()}'),
              if (duration.peak != null)
                Text('${l10n.substancePeak}: ${duration.peak!.format()}'),
              if (duration.offset != null)
                Text('${l10n.substanceOffset}: ${duration.offset!.format()}'),
              if (duration.total != null)
                Text('${l10n.substanceTotal}: ${duration.total!.format()}'),
              if (duration.afterglow != null)
                Text(
                  '${l10n.substanceAfterglow}: ${duration.afterglow!.format()}',
                ),
            ],
          ],
        ),
      ),
    );
  }
}
