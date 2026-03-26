import 'package:flutter/material.dart';

/// Small pill showing candidate pool counts from [SearchMetadata].
final class TimingChartCountChip extends StatelessWidget {
  /// Creates the chip.
  const TimingChartCountChip({
    super.key,
    required this.label,
    required this.count,
    required this.backgroundColor,
  });

  /// Short label (e.g. `Pool`).
  final String label;

  /// Numeric value.
  final int count;

  /// Chip background colour.
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
        child: Text(
          '$label: $count',
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    );
  }
}
