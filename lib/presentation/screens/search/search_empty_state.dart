import 'package:flutter/material.dart';

/// Placeholder shown before the first hybrid search completes.
final class SearchEmptyState extends StatelessWidget {
  /// Creates the empty state.
  const SearchEmptyState({super.key, required this.onSuggestionSelected});

  /// Fires when the user taps a canned suggestion chip.
  final ValueChanged<String> onSuggestionSelected;

  static const List<String> _suggestions = <String>[
    'What is Flutter?',
    'How do isolates work?',
    'flutter state management',
    'dart async await',
    'flutter animation',
    'null safety dart',
  ];

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(
                Icons.manage_search_rounded,
                size: 64.0,
                color: colorScheme.primary.withValues(alpha: 0.3),
              ),
              const SizedBox(height: 16.0),
              Text(
                'Search the Flutter & Dart FAQ',
                style: Theme.of(context)
                    .textTheme
                    .titleMedium
                    ?.copyWith(color: colorScheme.onSurfaceVariant),
              ),
              const SizedBox(height: 8.0),
              Text(
                '30 entries · vector + FTS + typo-tolerant · 100% offline',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: colorScheme.outline),
              ),
              const SizedBox(height: 24.0),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                alignment: WrapAlignment.center,
                children: <Widget>[
                  for (final String suggestion in _suggestions)
                    ActionChip(
                      label: Text(suggestion),
                      onPressed: () => onSuggestionSelected(suggestion),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
