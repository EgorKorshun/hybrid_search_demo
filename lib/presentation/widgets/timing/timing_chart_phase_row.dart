import 'package:flutter/material.dart';

import 'package:hybrid_search_demo/presentation/widgets/timing/timing_phase_descriptor.dart';

/// One legend row with a mini progress bar for a single phase.
final class TimingChartPhaseRow extends StatelessWidget {
  /// Creates the row.
  const TimingChartPhaseRow({
    super.key,
    required this.phase,
    required this.milliseconds,
    required this.totalMilliseconds,
  });

  /// Descriptor driving colours/labels.
  final TimingPhaseDescriptor phase;

  /// Duration spent in this phase.
  final double milliseconds;

  /// Whole-query duration for normalising the bar.
  final double totalMilliseconds;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0),
      child: Row(
        children: <Widget>[
          Container(
            width: 10.0,
            height: 10.0,
            decoration: BoxDecoration(
              color: phase.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8.0),
          SizedBox(
            width: 52.0,
            child: Text(
              phase.label,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Expanded(
            child: LinearProgressIndicator(
              value: milliseconds / totalMilliseconds,
              color: phase.color,
              backgroundColor: phase.color.withValues(alpha: 0.15),
              minHeight: 6.0,
              borderRadius: BorderRadius.circular(3.0),
            ),
          ),
          const SizedBox(width: 8.0),
          SizedBox(
            width: 52.0,
            child: Text(
              '${milliseconds.toStringAsFixed(2)} ms',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontFeatures: const <FontFeature>[
                  FontFeature.tabularFigures(),
                ],
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
