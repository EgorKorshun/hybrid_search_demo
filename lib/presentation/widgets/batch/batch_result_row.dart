import 'package:flutter/material.dart';
import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

/// One line inside [BatchPanel] tying a query string to its top hit.
final class BatchResultRow extends StatelessWidget {
  /// Creates a row.
  const BatchResultRow({
    super.key,
    required this.query,
    required this.results,
  });

  /// Sub-query executed inside the batch call.
  final String query;

  /// Ranked hits for [query] (may be empty).
  final List<SearchResult> results;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final SearchResult? top = results.isNotEmpty ? results.first : null;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Icon(Icons.search, size: 14.0, color: colorScheme.outline),
        const SizedBox(width: 6.0),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '"$query"',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontStyle: FontStyle.italic,
                      color: colorScheme.onSurface,
                    ),
              ),
              if (top != null) ...<Widget>[
                const SizedBox(height: 2.0),
                Text(
                  '→ ${top.entry.question}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ] else
                Text(
                  '→ no results',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: colorScheme.outline),
                ),
            ],
          ),
        ),
        if (top != null)
          Text(
            top.score.toStringAsFixed(2),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
          ),
      ],
    );
  }
}
