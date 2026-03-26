import 'package:flutter/material.dart';
import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

import 'package:hybrid_search_demo/presentation/widgets/timing/timing_chart_badge.dart';
import 'package:hybrid_search_demo/presentation/widgets/timing/timing_chart_count_chip.dart';
import 'package:hybrid_search_demo/presentation/widgets/timing/timing_chart_phase_row.dart';
import 'package:hybrid_search_demo/presentation/widgets/timing/timing_phase_descriptor.dart';
import 'package:hybrid_search_demo/presentation/widgets/timing/timing_phase_key.dart';

/// Horizontal stacked bar chart for per-phase search latency.
final class TimingChart extends StatelessWidget {
  /// Creates the chart.
  const TimingChart({
    super.key,
    required this.metadata,
    this.cacheHit = false,
  });

  /// Telemetry produced by the hybrid engine.
  final SearchMetadata metadata;

  /// Whether the embed step was served from the LRU cache.
  final bool cacheHit;

  double _millisecondsFor(TimingPhaseKey key) => switch (key) {
        TimingPhaseKey.embed => metadata.embedMs,
        TimingPhaseKey.vector => metadata.vectorMs,
        TimingPhaseKey.fts => metadata.ftsMs,
        TimingPhaseKey.typo => metadata.typoMs,
        TimingPhaseKey.rerank => metadata.rerankMs,
      };

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final double total = metadata.totalMs.clamp(0.001, double.infinity);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Text(
                  'Search timing',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const Spacer(),
                if (cacheHit)
                  TimingChartBadge('CACHE HIT', Colors.green.shade700),
                const SizedBox(width: 8.0),
                TimingChartBadge(
                  '${metadata.totalMs.toStringAsFixed(1)} ms total',
                  colorScheme.primary,
                ),
              ],
            ),
            const SizedBox(height: 12.0),
            ClipRRect(
              borderRadius: BorderRadius.circular(4.0),
              child: SizedBox(
                height: 12.0,
                child: Row(
                  children: <Widget>[
                    for (final TimingPhaseDescriptor phase
                        in TimingPhaseDescriptor.searchPhases)
                      Flexible(
                        flex: (_millisecondsFor(phase.key) / total * 1000.0)
                            .round()
                            .clamp(0, 1000),
                        child: ColoredBox(color: phase.color),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10.0),
            for (final TimingPhaseDescriptor phase
                in TimingPhaseDescriptor.searchPhases)
              TimingChartPhaseRow(
                phase: phase,
                milliseconds: _millisecondsFor(phase.key),
                totalMilliseconds: total,
              ),
            const Divider(height: 20.0),
            Row(
              children: <Widget>[
                TimingChartCountChip(
                  label: 'Pool',
                  count: metadata.candidateCount,
                  backgroundColor: colorScheme.secondaryContainer,
                ),
                const SizedBox(width: 6.0),
                TimingChartCountChip(
                  label: 'Vec',
                  count: metadata.vectorCandidateCount,
                  backgroundColor: colorScheme.tertiaryContainer,
                ),
                const SizedBox(width: 6.0),
                TimingChartCountChip(
                  label: 'KW',
                  count: metadata.keywordCandidateCount,
                  backgroundColor: Colors.orange.shade100,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
