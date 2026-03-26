import 'dart:async';

import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'package:hybrid_search_demo/domain/corpus/corpus_builder.dart';
import 'package:hybrid_search_demo/domain/embedding/simple_embedder.dart';
import 'package:hybrid_search_demo/domain/search/category_boost_reranker.dart';
import 'package:hybrid_search_demo/domain/search/reranker_mode.dart';
import 'package:hybrid_search_demo/domain/search/search_with_metadata_result.dart';

/// Facade around [HybridSearchEngine] used by the Flutter UI layer.
///
/// Responsibilities:
/// * Bootstraps the in-memory SQLite schema and FAQ embeddings.
/// * Exposes typed search APIs with telemetry-friendly metadata.
/// * Allows hot-swapping [HybridSearchConfig] and reranker strategies.
final class SearchService {
  /// Creates a service with optional embed-cache sizing and rerank preset.
  SearchService({
    this.embedCacheSize = 32,
    this.rerankerMode = RerankerMode.heuristic,
  });

  /// LRU capacity forwarded to the engine (`0` disables caching).
  int embedCacheSize;

  /// Active reranker preset mirrored in the Config Lab.
  RerankerMode rerankerMode;

  HybridSearchEngine? _engine;
  List<SearchEntry>? _entries;
  List<Embedding>? _embeddings;

  HybridSearchConfig _config = const HybridSearchConfig(
    embeddingDim: 32,
    candidatePoolSize: 15,
    hnswSearchK: 15,
    ftsLimit: 20,
  );

  /// Latest hybrid configuration snapshot.
  HybridSearchConfig get config => _config;

  String? _lastQuery;

  /// Whether [initialize] completed successfully and [dispose] was not called.
  bool get isInitialized => _engine?.isInitialized ?? false;

  /// Number of indexed FAQ rows (mirrors embedding list length).
  int get entryCount => _engine?.entryCount ?? 0;

  /// Builds SQLite, materialises embeddings, and opens the hybrid engine.
  Future<void> initialize() async {
    if (isInitialized) {
      return;
    }

    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;

    _entries ??= buildSearchEntries();
    _embeddings ??= buildEntryEmbeddings(_entries!);

    final Database db = await _openFaqDatabase(_entries!);
    _engine = HybridSearchEngine(
      db: db,
      embeddings: _embeddings!,
      embedder: const SimpleEmbedder(),
      config: _config,
      reranker: _createReranker(),
      embedCacheSize: embedCacheSize,
    );
    await _engine!.initialize();
  }

  /// Tears down native DB handles without clearing cached corpus tensors.
  Future<void> dispose() async {
    await _engine?.dispose();
    _engine = null;
  }

  /// Full dispose + [initialize] cycle for lifecycle demonstrations.
  Future<void> reinitialize() async {
    await dispose();
    await initialize();
  }

  /// Rebuilds the engine after applying partial configuration overrides.
  Future<void> reconfigure({
    int? candidatePoolSize,
    int? ftsLimit,
    int? embedCacheSize,
    RerankerMode? rerankerMode,
  }) async {
    await dispose();
    _config = _config.copyWith(
      candidatePoolSize: candidatePoolSize,
      hnswSearchK: candidatePoolSize,
      ftsLimit: ftsLimit,
    );
    if (embedCacheSize != null) {
      this.embedCacheSize = embedCacheSize;
    }
    if (rerankerMode != null) {
      this.rerankerMode = rerankerMode;
    }
    _lastQuery = null;
    await initialize();
  }

  /// Runs a single query and returns ranked hits, timing, and cache telemetry.
  Future<SearchWithMetadataResult> searchWithMetadata(
    String query, {
    int limit = 5,
  }) async {
    _ensureEngineReady();

    final bool repeatedQuery = _lastQuery == query;
    _lastQuery = query;

    final ({List<SearchResult> results, SearchMetadata metadata}) response =
        await _engine!.searchWithMetadata(query, limit: limit);

    return (
      results: response.results,
      metadata: response.metadata,
      cacheHit: repeatedQuery && response.metadata.embedMs < 0.1,
    );
  }

  /// Dispatches multiple queries through a single engine call (embed cache hot).
  Future<List<List<SearchResult>>> searchBatch(
    List<String> queries, {
    int limit = 2,
  }) async {
    _ensureEngineReady();
    return _engine!.searchBatch(queries, limit: limit);
  }

  Future<Database> _openFaqDatabase(List<SearchEntry> entries) async {
    return openDatabase(
      inMemoryDatabasePath,
      version: 1,
      onCreate: (Database db, int _) async {
        await db.execute('''
          CREATE TABLE entries (
            id       INTEGER PRIMARY KEY,
            category TEXT NOT NULL,
            question TEXT NOT NULL,
            answer   TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE VIRTUAL TABLE fts USING fts5(
            question,
            content=entries,
            content_rowid=id
          )
        ''');
        for (final SearchEntry e in entries) {
          await db.insert('entries', e.toMap());
          await db.insert('fts', <String, Object?>{'question': e.question});
        }
      },
    );
  }

  RerankerInterface _createReranker() => switch (rerankerMode) {
        RerankerMode.heuristic => const HeuristicReranker(),
        RerankerMode.boostBasics =>
          const CategoryBoostReranker(boostedCategory: 'Basics'),
        RerankerMode.boostAsync =>
          const CategoryBoostReranker(boostedCategory: 'Async & Concurrency'),
        RerankerMode.boostState =>
          const CategoryBoostReranker(boostedCategory: 'State Management'),
        RerankerMode.boostUI =>
          const CategoryBoostReranker(boostedCategory: 'UI & Layout'),
        RerankerMode.boostTesting =>
          const CategoryBoostReranker(boostedCategory: 'Testing & Tools'),
      };

  void _ensureEngineReady() {
    if (!isInitialized) {
      throw StateError(
        'SearchService is not initialised — call initialize() first.',
      );
    }
  }
}
