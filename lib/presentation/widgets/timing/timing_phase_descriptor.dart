import 'package:flutter/material.dart';

import 'package:hybrid_search_demo/presentation/widgets/timing/timing_phase_key.dart';

/// Presentation metadata for a timing slice in the search timing chart.
final class TimingPhaseDescriptor {
  /// Creates a descriptor.
  const TimingPhaseDescriptor(this.label, this.color, this.key);

  /// Human-readable phase label.
  final String label;

  /// Colour used for the stacked bar and legend.
  final Color color;

  /// Key used to read milliseconds from [SearchMetadata].
  final TimingPhaseKey key;

  /// Ordered phases rendered left-to-right in the stacked bar.
  static const List<TimingPhaseDescriptor> searchPhases =
      <TimingPhaseDescriptor>[
    TimingPhaseDescriptor('Embed', Colors.deepPurple, TimingPhaseKey.embed),
    TimingPhaseDescriptor('Vector', Colors.indigo, TimingPhaseKey.vector),
    TimingPhaseDescriptor('FTS', Colors.blue, TimingPhaseKey.fts),
    TimingPhaseDescriptor('Typo', Colors.cyan, TimingPhaseKey.typo),
    TimingPhaseDescriptor('Rerank', Colors.teal, TimingPhaseKey.rerank),
  ];
}
