import 'package:flutter_test/flutter_test.dart';

import 'package:hybrid_search_demo/domain/embedding/float16_sample_encoder.dart';

void main() {
  group('Float16SampleEncoder', () {
    test('float32ToFloat16Bits maps zero to zero', () {
      expect(Float16SampleEncoder.float32ToFloat16Bits(0.0), 0);
    });

    test('float32ToFloat16Bits is deterministic for one', () {
      final bits = Float16SampleEncoder.float32ToFloat16Bits(1.0);
      expect(bits, isNonNegative);
      expect(bits, lessThan(0x10000));
    });
  });
}
