import 'package:flutter/material.dart';
import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

/// Material card summarising one ranked FAQ hit.
final class ResultCard extends StatelessWidget {
  /// Creates the card.
  const ResultCard({
    super.key,
    required this.result,
    required this.rank,
    this.onTap,
  });

  /// Engine result payload.
  final SearchResult result;

  /// 1-based position in the current result list.
  final int rank;

  /// Optional tap handler (opens the detail sheet from the parent).
  final VoidCallback? onTap;

  static const Map<String, Color> _categoryColors = <String, Color>{
    'Basics': Colors.indigo,
    'State Management': Colors.teal,
    'Async & Concurrency': Colors.deepOrange,
    'UI & Layout': Colors.purple,
    'Testing & Tools': Colors.green,
  };

  @override
  Widget build(BuildContext context) {
    final SearchEntry entry = result.entry;
    final Color categoryColor =
        _categoryColors[entry.category] ?? Colors.blueGrey;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  SizedBox(
                    width: 26.0,
                    height: 26.0,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: colorScheme.primaryContainer,
                        shape: BoxShape.circle,
                      ),
                      child: Align(
                        child: Text(
                          '$rank',
                          style: TextStyle(
                            fontSize: 12.0,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10.0),
                  Chip(
                    label: Text(entry.category),
                    labelStyle: TextStyle(
                      fontSize: 11.0,
                      color: categoryColor,
                      fontWeight: FontWeight.w600,
                    ),
                    backgroundColor: categoryColor.withValues(alpha: 0.1),
                    side:
                        BorderSide(color: categoryColor.withValues(alpha: 0.3)),
                    visualDensity: VisualDensity.compact,
                    padding: EdgeInsets.zero,
                  ),
                  const Spacer(),
                  Text(
                    'score ${result.score.toStringAsFixed(3)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
              const SizedBox(height: 8.0),
              Text(
                entry.question,
                style: Theme.of(context)
                    .textTheme
                    .titleSmall
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6.0),
              Text(
                entry.answer,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: colorScheme.onSurfaceVariant),
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8.0),
              Align(
                alignment: Alignment.centerRight,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colorScheme.surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(6.0),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 7.0, vertical: 2.0),
                    child: Text(
                      result.method,
                      style:
                          TextStyle(fontSize: 10.0, color: colorScheme.outline),
                    ),
                  ),
                ),
              ),
              if (onTap != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    'Tap to inspect entry.toMap() / fromMap()',
                    style:
                        TextStyle(fontSize: 10.0, color: colorScheme.outline),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
