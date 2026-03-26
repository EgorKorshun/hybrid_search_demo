import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

/// Aggregated payload from [SearchService.searchWithMetadata].
///
/// Extends the engine’s [SearchMetadata] with an application-level
/// [cacheHit] flag derived from repeated queries and near-zero embed time.
typedef SearchWithMetadataResult = ({
  List<SearchResult> results,
  SearchMetadata metadata,
  bool cacheHit,
});
