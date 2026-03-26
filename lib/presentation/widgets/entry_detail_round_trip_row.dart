import 'package:flutter/material.dart';

/// Checkbox-style row describing equality/hashCode checks.
final class EntryDetailRoundTripRow extends StatelessWidget {
  /// Creates the row.
  const EntryDetailRoundTripRow(this.label, this.ok, {super.key});

  /// Assertion description.
  final String label;

  /// Whether the assertion succeeded.
  final bool ok;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3.0),
      child: Row(
        children: <Widget>[
          Icon(
            ok ? Icons.check_circle : Icons.cancel,
            size: 16.0,
            color: ok ? Colors.green : Colors.red,
          ),
          const SizedBox(width: 8.0),
          Text(label, style: const TextStyle(fontSize: 13.0)),
        ],
      ),
    );
  }
}
