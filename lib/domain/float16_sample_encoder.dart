import 'dart:typed_data';

/// Minimal float32 → IEEE-754 half-precision encoder for demo buffers.
///
/// Not a full SIMD implementation; sufficient for the toolkit visualisation.
final class Float16SampleEncoder {
  Float16SampleEncoder._();

  /// Converts a scalar value to a float16 bit pattern (little-endian payload).
  static int float32ToFloat16Bits(double value) {
    if (value == 0.0) {
      return 0;
    }
    if (value.isNaN) {
      return 0x7E00;
    }
    if (!value.isFinite) {
      return value > 0 ? 0x7C00 : 0xFC00;
    }
    final ByteData bd = ByteData(4)
      ..setFloat32(0, value.toDouble(), Endian.big);
    final int bits = bd.getUint32(0, Endian.big);
    final int sign = bits >> 31;
    final int exp = ((bits >> 23) & 0xFF) - 127 + 15;
    if (exp <= 0) {
      return sign << 15;
    }
    if (exp >= 31) {
      return (sign << 15) | 0x7C00;
    }
    final int mantissa = (bits & 0x7FFFFF) >> 13;
    return (sign << 15) | (exp << 10) | mantissa;
  }
}
