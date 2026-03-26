/// Identifies which reranker implementation the search service should inject.
///
/// The baseline mode uses the package heuristic; alternate values apply a
/// category-aware score boost for pedagogy in the Config Lab.
enum RerankerMode {
  /// Default fusion heuristic from `flutter_hybrid_search`.
  heuristic('Default HeuristicReranker'),

  /// Custom reranker favouring the **Basics** category.
  boostBasics('Boost: Basics'),

  /// Custom reranker favouring **Async & Concurrency**.
  boostAsync('Boost: Async & Concurrency'),

  /// Custom reranker favouring **State Management**.
  boostState('Boost: State Management'),

  /// Custom reranker favouring **UI & Layout**.
  boostUI('Boost: UI & Layout'),

  /// Custom reranker favouring **Testing & Tools**.
  boostTesting('Boost: Testing & Tools');

  /// Human-readable label shown in the Config Lab UI.
  const RerankerMode(this.label);

  /// Localised menu caption for this mode.
  final String label;
}
