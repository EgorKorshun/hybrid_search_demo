import 'package:flutter/material.dart';

import 'package:hybrid_search_demo/domain/search/search_service.dart';

/// High-level summary of engine readiness and active rerank preset.
final class ConfigLabStatusCard extends StatelessWidget {
  /// Creates the card.
  const ConfigLabStatusCard({super.key, required this.searchService});

  /// Engine whose lifecycle is being inspected.
  final SearchService searchService;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final bool ready = searchService.isInitialized;

    return Card(
      color: ready
          ? Colors.green.withValues(alpha: 0.1)
          : Colors.orange.withValues(alpha: 0.1),
      child: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Icon(
              ready ? Icons.check_circle : Icons.pending_outlined,
              color: ready ? Colors.green : Colors.orange,
            ),
            const SizedBox(width: 12.0),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    ready ? 'Engine initialised' : 'Engine not initialised',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: ready
                          ? Colors.green.shade700
                          : Colors.orange.shade700,
                    ),
                  ),
                  Text(
                    ready
                        ? '${searchService.entryCount} entries · '
                            'cacheSize=${searchService.embedCacheSize} · '
                            '${searchService.rerankerMode.label}'
                        : 'Call initialize() to start the engine.',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: colorScheme.outline),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
