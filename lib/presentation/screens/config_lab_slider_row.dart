import 'package:flutter/material.dart';

/// Labelled [Slider] with a live numeric readout.
final class ConfigLabSliderRow extends StatelessWidget {
  /// Creates the row.
  const ConfigLabSliderRow({
    super.key,
    required this.label,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  /// Field name shown on the left.
  final String label;

  /// Current slider position.
  final double value;

  /// Minimum inclusive bound.
  final double min;

  /// Maximum inclusive bound.
  final double max;

  /// Discrete steps between [min] and [max].
  final int divisions;

  /// Notifies when the user drags the thumb.
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(label, style: Theme.of(context).textTheme.bodySmall),
            const Spacer(),
            Text(
              value.round().toString(),
              style: Theme.of(context)
                  .textTheme
                  .bodySmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
