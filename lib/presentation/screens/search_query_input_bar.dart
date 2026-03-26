import 'package:flutter/material.dart';

/// Material search field with loading affordance on the trailing edge.
final class SearchQueryInputBar extends StatelessWidget {
  /// Creates the bar.
  const SearchQueryInputBar({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onSubmit,
    required this.loading,
  });

  /// Bound text controller owned by [SearchTabState].
  final TextEditingController controller;

  /// Focus node for keyboard actions.
  final FocusNode focusNode;

  /// Invoked on IME search action or send button tap.
  final ValueChanged<String> onSubmit;

  /// When `true`, shows an indeterminate progress icon instead of send.
  final bool loading;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    return ColoredBox(
      color: colorScheme.surface,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16.0, 8.0, 16.0, 16.0),
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          textInputAction: TextInputAction.search,
          onSubmitted: onSubmit,
          decoration: InputDecoration(
            hintText: 'Ask anything about Flutter or Dart…',
            prefixIcon: const Icon(Icons.search),
            suffixIcon: loading
                ? const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: SizedBox(
                      width: 20.0,
                      height: 20.0,
                      child: CircularProgressIndicator(strokeWidth: 2.0),
                    ),
                  )
                : IconButton(
                    icon: const Icon(Icons.send_rounded),
                    onPressed: () => onSubmit(controller.text),
                  ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(28.0),
            ),
            filled: true,
            fillColor: colorScheme.surfaceContainerLow,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 0.0,
              horizontal: 20.0,
            ),
          ),
        ),
      ),
    );
  }
}
