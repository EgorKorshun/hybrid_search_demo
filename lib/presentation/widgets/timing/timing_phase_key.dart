/// Identifies a latency bucket inside [SearchMetadata].
enum TimingPhaseKey {
  /// Embedding generation.
  embed,

  /// Vector/HNSW retrieval.
  vector,

  /// Full-text search.
  fts,

  /// Typo-tolerant fallbacks.
  typo,

  /// Final reranking.
  rerank,
}
