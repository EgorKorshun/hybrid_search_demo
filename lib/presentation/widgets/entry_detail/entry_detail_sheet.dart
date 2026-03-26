import 'package:flutter/material.dart';
import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

import 'package:hybrid_search_demo/presentation/widgets/entry_detail/entry_detail_code_box.dart';
import 'package:hybrid_search_demo/presentation/widgets/entry_detail/entry_detail_map_display.dart';
import 'package:hybrid_search_demo/presentation/widgets/entry_detail/entry_detail_metric_badge.dart';
import 'package:hybrid_search_demo/presentation/widgets/entry_detail/entry_detail_round_trip_row.dart';
import 'package:hybrid_search_demo/presentation/widgets/entry_detail/entry_detail_section_title.dart';

/// Modal sheet that inspects a [SearchResult] and validates `toMap` plumbing.
final class EntryDetailSheet extends StatelessWidget {
  /// Creates the sheet for a single [result].
  const EntryDetailSheet({super.key, required this.result});

  /// Ranked hit to inspect.
  final SearchResult result;

  /// Presents the sheet above the current route.
  static void show(BuildContext context, {required SearchResult result}) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
      ),
      builder: (_) => EntryDetailSheet(result: result),
    );
  }

  @override
  Widget build(BuildContext context) {
    final SearchEntry entry = result.entry;
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final Map<String, Object> map = entry.toMap();
    final SearchEntry reconstructed = SearchEntry.fromMap(map);
    final bool roundTripOk = reconstructed == entry;

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, ScrollController scrollController) => ListView(
        controller: scrollController,
        padding: const EdgeInsets.fromLTRB(20.0, 8.0, 20.0, 32.0),
        children: <Widget>[
          Center(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: SizedBox(
                width: 40.0,
                height: 4.0,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: colorScheme.outline.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(2.0),
                  ),
                ),
              ),
            ),
          ),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  'SearchResult',
                  style: Theme.of(context)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
              ),
              EntryDetailMetricBadge(
                'score ${result.score.toStringAsFixed(4)}',
                colorScheme.primary,
              ),
              const SizedBox(width: 6.0),
              EntryDetailMetricBadge(result.method, colorScheme.secondary),
            ],
          ),
          const SizedBox(height: 16.0),
          const EntryDetailSectionTitle('entry.toMap()'),
          const SizedBox(height: 6.0),
          EntryDetailMapDisplay(map),
          const SizedBox(height: 12.0),
          const EntryDetailSectionTitle('SearchEntry.fromMap(map) round-trip'),
          const SizedBox(height: 6.0),
          EntryDetailRoundTripRow('reconstructed == entry', roundTripOk),
          EntryDetailRoundTripRow(
            'hashCode match',
            reconstructed.hashCode == entry.hashCode,
          ),
          const SizedBox(height: 16.0),
          const EntryDetailSectionTitle('entry.answer'),
          const SizedBox(height: 6.0),
          DecoratedBox(
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8.0),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(entry.answer),
            ),
          ),
          const SizedBox(height: 16.0),
          const EntryDetailSectionTitle('entry.toString()'),
          const SizedBox(height: 6.0),
          EntryDetailCodeBox(entry.toString()),
          const SizedBox(height: 12.0),
          const EntryDetailSectionTitle('result.toString()'),
          const SizedBox(height: 6.0),
          EntryDetailCodeBox(result.toString()),
        ],
      ),
    );
  }
}
