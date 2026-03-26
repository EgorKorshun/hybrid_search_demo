import 'package:flutter/material.dart';
import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

import 'package:hybrid_search_demo/presentation/screens/config_lab/config_lab_code_block.dart';
import 'package:hybrid_search_demo/presentation/screens/config_lab/config_lab_lifecycle_row.dart';
import 'package:hybrid_search_demo/presentation/screens/config_lab/config_lab_reranker_option.dart';
import 'package:hybrid_search_demo/presentation/screens/config_lab/config_lab_section_header.dart';
import 'package:hybrid_search_demo/presentation/screens/config_lab/config_lab_slider_row.dart';
import 'package:hybrid_search_demo/presentation/screens/config_lab/config_lab_status_card.dart';
import 'package:hybrid_search_demo/presentation/screens/config_lab/config_lab_tab.dart';
import 'package:hybrid_search_demo/domain/search/reranker_mode.dart';

/// Mutable UI state backing [ConfigLabTab].
final class ConfigLabTabState extends State<ConfigLabTab> {
  late int _candidatePoolSize;
  late int _ftsLimit;
  late int _embedCacheSize;
  late RerankerMode _rerankerMode;
  bool _mutationInFlight = false;

  @override
  void initState() {
    super.initState();
    _hydrateFromService();
  }

  void _hydrateFromService() {
    _candidatePoolSize = widget.searchService.config.candidatePoolSize;
    _ftsLimit = widget.searchService.config.ftsLimit;
    _embedCacheSize = widget.searchService.embedCacheSize;
    _rerankerMode = widget.searchService.rerankerMode;
  }

  Future<void> _applyConfiguration() async {
    setState(() => _mutationInFlight = true);
    try {
      await widget.searchService.reconfigure(
        candidatePoolSize: _candidatePoolSize,
        ftsLimit: _ftsLimit,
        embedCacheSize: _embedCacheSize,
        rerankerMode: _rerankerMode,
      );
      widget.onConfigurationChanged();
    } finally {
      if (mounted) {
        setState(() => _mutationInFlight = false);
      }
    }
  }

  Future<void> _disposeEngine() async {
    setState(() => _mutationInFlight = true);
    await widget.searchService.dispose();
    widget.onConfigurationChanged();
    if (mounted) {
      setState(() => _mutationInFlight = false);
    }
  }

  Future<void> _reinitializeEngine() async {
    setState(() => _mutationInFlight = true);
    await widget.searchService.reinitialize();
    widget.onConfigurationChanged();
    if (mounted) {
      setState(() => _mutationInFlight = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Config Lab'),
        centerTitle: false,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: <Widget>[
          ConfigLabStatusCard(searchService: widget.searchService),
          const SizedBox(height: 16.0),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const ConfigLabSectionHeader('HybridSearchConfig.copyWith()'),
                  const SizedBox(height: 4.0),
                  Text(
                    'Changes take effect after "Apply". Engine reinitialises '
                    'with the new config via copyWith().',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: colorScheme.outline),
                  ),
                  const SizedBox(height: 16.0),
                  ConfigLabSliderRow(
                    label: 'candidatePoolSize',
                    value: _candidatePoolSize.toDouble(),
                    min: 5.0,
                    max: 50.0,
                    divisions: 9,
                    onChanged: (double v) =>
                        setState(() => _candidatePoolSize = v.round()),
                  ),
                  ConfigLabSliderRow(
                    label: 'ftsLimit',
                    value: _ftsLimit.toDouble(),
                    min: 5.0,
                    max: 50.0,
                    divisions: 9,
                    onChanged: (double v) =>
                        setState(() => _ftsLimit = v.round()),
                  ),
                  ConfigLabSliderRow(
                    label: 'embedCacheSize (0 = disabled)',
                    value: _embedCacheSize.toDouble(),
                    min: 0.0,
                    max: 64.0,
                    divisions: 8,
                    onChanged: (double v) =>
                        setState(() => _embedCacheSize = v.round()),
                  ),
                  const SizedBox(height: 12.0),
                  ConfigLabCodeBlock(
                    'config.copyWith(\n'
                    '  candidatePoolSize: $_candidatePoolSize,\n'
                    '  ftsLimit: $_ftsLimit,\n'
                    '  hnswSearchK: $_candidatePoolSize,\n'
                    ')',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const ConfigLabSectionHeader('RerankerInterface'),
                  const SizedBox(height: 4.0),
                  Text(
                    'Default: HeuristicReranker.\n'
                    'Category Boost: CategoryBoostReranker (custom impl) '
                    'adds +0.3 to entries in the selected category.',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: colorScheme.outline),
                  ),
                  const SizedBox(height: 12.0),
                  for (final RerankerMode mode in RerankerMode.values)
                    ConfigLabRerankerOption(
                      label: mode.label,
                      selected: _rerankerMode == mode,
                      onTap: () => setState(() => _rerankerMode = mode),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          FilledButton.icon(
            onPressed: _mutationInFlight ? null : _applyConfiguration,
            icon: _mutationInFlight
                ? const SizedBox(
                    width: 16.0,
                    height: 16.0,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.0,
                      color: Colors.white,
                    ),
                  )
                : const Icon(Icons.check),
            label: const Text('Apply Config (reconfigure + reinit)'),
          ),
          const SizedBox(height: 24.0),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const ConfigLabSectionHeader('Engine lifecycle'),
                  const SizedBox(height: 4.0),
                  Text(
                    'isInitialized, dispose(), initialize() — '
                    'demonstrated with manual controls.',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: colorScheme.outline),
                  ),
                  const SizedBox(height: 16.0),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: (_mutationInFlight ||
                                  !widget.searchService.isInitialized)
                              ? null
                              : _disposeEngine,
                          icon: const Icon(Icons.stop_circle_outlined),
                          label: const Text('dispose()'),
                        ),
                      ),
                      const SizedBox(width: 12.0),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: (_mutationInFlight ||
                                  widget.searchService.isInitialized)
                              ? null
                              : _reinitializeEngine,
                          icon: const Icon(Icons.play_circle_outline),
                          label: const Text('initialize()'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12.0),
                  ConfigLabLifecycleRow(
                    'isInitialized',
                    widget.searchService.isInitialized,
                  ),
                  ConfigLabLifecycleRow(
                    'entryCount',
                    widget.searchService.entryCount > 0,
                    positiveLabel: '${widget.searchService.entryCount} entries',
                    negativeLabel: '0 (not initialised)',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24.0),
          Card(
            color: colorScheme.secondaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  const ConfigLabSectionHeader(
                      'HeuristicReranker scoring formula'),
                  const SizedBox(height: 8.0),
                  ConfigLabCodeBlock(
                    'score = vectorScore\n'
                    '      + ftsBoost     (${SearchRanking.ftsBoost}  if FTS5 match)\n'
                    '      + typoBoost    (${SearchRanking.typoBoost}  if typo-only match)\n'
                    '      + conciseBoost (0–${SearchRanking.conciseMatchBoost} based on question length)',
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    'singleIfPerfect threshold: ${SearchRanking.perfectScoreThreshold}',
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(fontFamily: 'monospace'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
