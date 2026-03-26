# Hybrid Search Demo

A **Flutter sample application** demonstrating the **[`flutter_hybrid_search`](https://pub.dev/packages/flutter_hybrid_search)** package — an offline hybrid search engine that combines vector similarity (cosine / HNSW), SQLite **FTS5** full-text search, typo-tolerant keyword matching, and pluggable reranking, without any cloud dependency.

**Package on pub.dev:** [https://pub.dev/packages/flutter_hybrid_search](https://pub.dev/packages/flutter_hybrid_search)

This repo is **not** the library itself; it is a **UI and integration demo** built on top of that API (in-memory FAQ corpus, Config Lab for `HybridSearchConfig` / rerankers, toolkit tab for `SearchRanking` and `Float16Store`, live logging via `package:logging`).

## Project layout (layers)

| Layer            | Path                                     | Role                                                                                                                                                     |
|------------------|------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------|
| **Application**  | [`lib/app/`](lib/app/)                   | `main.dart` entry, root `MaterialApp`, log wiring, splash until the engine is ready                                                                      |
| **Domain**       | [`lib/domain/`](lib/domain/)             | [`SearchService`](lib/domain/search_service.dart), FAQ corpus, embedder, rerankers — re-exported from [`lib/domain/domain.dart`](lib/domain/domain.dart) |
| **Presentation** | [`lib/presentation/`](lib/presentation/) | Screens and widgets — barrel [`lib/presentation/presentation.dart`](lib/presentation/presentation.dart)                                                  |

Presentation depends on domain; domain does not depend on presentation.

## What this demo shows

- **`HybridSearchEngine`** lifecycle: `initialize`, `searchWithMetadata`, `searchBatch`, `dispose`, reconfigure via `HybridSearchConfig.copyWith`
- **Custom `Embedder`**: a small 32-D bag-of-words embedder (`SimpleEmbedder` + `BagOfWordsEmbedding`) so the app runs fully offline with no model assets
- **Custom `RerankerInterface`**: `CategoryBoostReranker` vs the built-in `HeuristicReranker`
- **Diagnostics**: `SearchMetadata` timing breakdown, embed LRU cache behaviour, structured logs from the `HybridSearchEngine` logger

## Requirements

- Flutter SDK (Dart 3)
- macOS / iOS / Android (as supported by Flutter and the underlying packages)

## Run

```bash
cd hybrid_search_demo
flutter pub get
flutter run
```

## Tests

**Unit / widget tests** (fast, no device required):

```bash
flutter test
```

**Integration test** — full engine path: SQLite FFI → `HybridSearchEngine` → `searchWithMetadata` + `searchBatch`:

```bash
flutter test integration_test/search_engine_integration_test.dart
```

The unit suite covers pure-Dart helpers (bag-of-words, corpus builders, related-query heuristics, Float16 sample encoding) plus a smoke widget test. The integration test validates the same stack the UI uses.

## Dependency note

`pubspec.yaml` may point `flutter_hybrid_search` at a **local path** for development. For a standalone project, use the published version:

```yaml
dependencies:
  flutter_hybrid_search: ^1.1.0
```

See the package README on [pub.dev](https://pub.dev/packages/flutter_hybrid_search) for full API documentation, schema, and embedding binary format.

## License

See the `flutter_hybrid_search` package license (MIT). This demo follows the same spirit for sample code.
# flutter_hybrid_search_demo
