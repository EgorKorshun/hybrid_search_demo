import 'package:flutter/material.dart';
import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

import 'package:hybrid_search_demo/presentation/screens/search/search_empty_state.dart';
import 'package:hybrid_search_demo/presentation/screens/search/search_query_input_bar.dart';
import 'package:hybrid_search_demo/presentation/screens/search/search_tab.dart';
import 'package:hybrid_search_demo/domain/search/search_with_metadata_result.dart';
import 'package:hybrid_search_demo/presentation/widgets/batch/batch_panel.dart';
import 'package:hybrid_search_demo/presentation/widgets/entry_detail/entry_detail_sheet.dart';
import 'package:hybrid_search_demo/presentation/widgets/log/log_panel.dart';
import 'package:hybrid_search_demo/presentation/widgets/common/related_query_suggestions.dart';
import 'package:hybrid_search_demo/presentation/widgets/common/result_card.dart';
import 'package:hybrid_search_demo/presentation/widgets/timing/timing_chart.dart';

/// Holds transient UI state for the Search tab (results, batch, loading flags).
final class SearchTabState extends State<SearchTab> {
  final TextEditingController _queryController = TextEditingController();
  final FocusNode _queryFocusNode = FocusNode();

  bool _searchInFlight = false;
  List<SearchResult> _results = <SearchResult>[];
  SearchMetadata? _lastMetadata;
  bool _embedCacheHit = false;

  List<String> _batchQueries = <String>[];
  List<List<SearchResult>> _batchResults = <List<SearchResult>>[];
  bool _batchLoading = false;

  Future<void> _runSearch(String query) async {
    query = query.trim();
    if (query.isEmpty) {
      return;
    }
    if (!widget.searchService.isInitialized) {
      return;
    }

    final ScaffoldMessengerState messenger = ScaffoldMessenger.of(context);

    setState(() {
      _searchInFlight = true;
      _batchResults = <List<SearchResult>>[];
      _batchQueries = <String>[];
    });

    try {
      final SearchWithMetadataResult response =
          await widget.searchService.searchWithMetadata(query, limit: 5);
      setState(() {
        _results = response.results;
        _lastMetadata = response.metadata;
        _embedCacheHit = response.cacheHit;
        _searchInFlight = false;
      });

      _batchLoading = true;
      final List<String> related = relatedQueriesFor(query);
      final List<List<SearchResult>> batch =
          await widget.searchService.searchBatch(related, limit: 2);
      if (mounted) {
        setState(() {
          _batchQueries = related;
          _batchResults = batch;
          _batchLoading = false;
        });
      }
    } on Object catch (e) {
      if (mounted) {
        setState(() => _searchInFlight = false);
        messenger.showSnackBar(
          SnackBar(content: Text('Search error: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surfaceContainerLowest,
      appBar: AppBar(
        backgroundColor: colorScheme.surface,
        elevation: 0.0,
        title: Row(
          children: <Widget>[
            Icon(Icons.search_rounded, color: colorScheme.primary),
            const SizedBox(width: 10.0),
            const Text(
              'DevSearch',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: <Widget>[
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Chip(
              avatar: Icon(
                widget.searchService.isInitialized
                    ? Icons.check_circle
                    : Icons.pending,
                size: 14.0,
                color: widget.searchService.isInitialized
                    ? Colors.green
                    : colorScheme.outline,
              ),
              label: Text(
                '${widget.searchService.entryCount} entries',
                style: const TextStyle(fontSize: 12.0),
              ),
              visualDensity: VisualDensity.compact,
            ),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          SearchQueryInputBar(
            controller: _queryController,
            focusNode: _queryFocusNode,
            onSubmit: _runSearch,
            loading: _searchInFlight,
          ),
          Expanded(
            child: _searchInFlight
                ? const Center(child: CircularProgressIndicator())
                : _results.isEmpty && _lastMetadata == null
                    ? SearchEmptyState(
                        onSuggestionSelected: (String suggestion) {
                          _queryController.text = suggestion;
                          _runSearch(suggestion);
                        },
                      )
                    : ListView(
                        padding:
                            const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 24.0),
                        children: <Widget>[
                          if (_lastMetadata != null) ...<Widget>[
                            TimingChart(
                              metadata: _lastMetadata!,
                              cacheHit: _embedCacheHit,
                            ),
                            const SizedBox(height: 12.0),
                          ],
                          if (_results.isEmpty)
                            const Center(
                              child: Padding(
                                padding: EdgeInsets.all(24.0),
                                child: Text(
                                  'No results — try a different query.',
                                ),
                              ),
                            )
                          else
                            for (int i = 0; i < _results.length; i++)
                              ResultCard(
                                result: _results[i],
                                rank: i + 1,
                                onTap: () => EntryDetailSheet.show(
                                  context,
                                  result: _results[i],
                                ),
                              ),
                          const SizedBox(height: 12.0),
                          if (_batchLoading)
                            const Center(
                              child: CircularProgressIndicator(),
                            ),
                          if (!_batchLoading && _batchQueries.isNotEmpty)
                            BatchPanel(
                              queries: _batchQueries,
                              batchResults: _batchResults,
                            ),
                          const SizedBox(height: 12.0),
                          LogPanel(records: widget.logRecords),
                        ],
                      ),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _queryController.dispose();
    _queryFocusNode.dispose();
    super.dispose();
  }
}
