import 'package:flutter_test/flutter_test.dart';

import 'package:hybrid_search_demo/app/hybrid_search_demo_app.dart';

void main() {
  testWidgets('App renders without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const HybridSearchDemoApp());
    // The loader screen shows while the engine initialises.
    expect(find.text('Initialising search engine…'), findsOneWidget);
  });
}
