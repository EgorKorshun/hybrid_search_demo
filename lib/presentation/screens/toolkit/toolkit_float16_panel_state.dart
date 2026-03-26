import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_hybrid_search/flutter_hybrid_search.dart';

import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_api_row.dart';
import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_float16_panel.dart';
import 'package:hybrid_search_demo/presentation/screens/toolkit/toolkit_section_header.dart';
import 'package:hybrid_search_demo/domain/embedding/float16_sample_encoder.dart';

/// Holds decode output after the user runs the sample demo.
final class ToolkitFloat16PanelState extends State<ToolkitFloat16Panel> {
  List<Float32List>? _decoded;
  String? _errorMessage;
  int? _vectorCount;
  int? _dimension;
  int? _byteLength;

  Uint8List _buildSampleBuffer() {
    const List<List<double>> rows = <List<double>>[
      <double>[1.0, 0.0, 0.0, 0.5],
      <double>[0.0, 1.0, 0.0, -0.5],
      <double>[0.0, 0.0, 1.0, 0.25],
    ];
    const int count = 3;
    const int dim = 4;
    final ByteData bd = ByteData(8 + count * dim * 2);
    bd.setUint32(0, count, Endian.little);
    bd.setUint32(4, dim, Endian.little);
    int offset = 8;
    for (final List<double> row in rows) {
      for (final double v in row) {
        bd.setUint16(
          offset,
          Float16SampleEncoder.float32ToFloat16Bits(v),
          Endian.little,
        );
        offset += 2;
      }
    }
    return bd.buffer.asUint8List();
  }

  void _runDecodeDemo() {
    try {
      final Uint8List bytes = _buildSampleBuffer();
      final int count = Float16Store.peekCount(bytes);
      final int dim = Float16Store.peekDimension(bytes);
      final List<Float32List> vectors = Float16Store.decode(bytes);
      setState(() {
        _decoded = vectors;
        _errorMessage = null;
        _vectorCount = count;
        _dimension = dim;
        _byteLength = bytes.length;
      });
    } on Object catch (e) {
      setState(() => _errorMessage = e.toString());
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const ToolkitSectionHeader('Binary format'),
            const SizedBox(height: 8.0),
            DecoratedBox(
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: const Padding(
                padding: EdgeInsets.all(10.0),
                child: Text(
                  'Offset  Bytes  Field\n'
                  '0       4      count     (uint32 LE)\n'
                  '4       4      dimension (uint32 LE)\n'
                  '8       N×D×2  Float16 vectors (IEEE 754 half, LE)',
                  style: TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 11.0,
                    color: Colors.greenAccent,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            FilledButton.icon(
              onPressed: _runDecodeDemo,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Decode sample buffer (3 vecs × dim 4)'),
            ),
            if (_errorMessage != null)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  _errorMessage!,
                  style: TextStyle(color: colorScheme.error),
                ),
              ),
            if (_decoded != null) ...<Widget>[
              const SizedBox(height: 16.0),
              ToolkitApiRow(
                methodName: 'Float16Store.peekCount(bytes)',
                resultText: '$_vectorCount vectors',
              ),
              ToolkitApiRow(
                methodName: 'Float16Store.peekDimension(bytes)',
                resultText: '$_dimension dims',
              ),
              ToolkitApiRow(
                methodName: 'Buffer size',
                resultText:
                    '$_byteLength B = 8 B header + ${_vectorCount! * _dimension! * 2} B data',
              ),
              const Divider(height: 16.0),
              Text(
                'Decoded Float32 vectors',
                style: Theme.of(context).textTheme.labelMedium,
              ),
              const SizedBox(height: 6.0),
              for (int i = 0; i < _decoded!.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2.0),
                  child: Row(
                    children: <Widget>[
                      SizedBox(
                        width: 32.0,
                        child: Text(
                          'v${i + 1}:',
                          style: TextStyle(
                            fontSize: 11.0,
                            fontFamily: 'monospace',
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        '[${_decoded![i].map((double x) => x.toStringAsFixed(3)).join(', ')}]',
                        style: const TextStyle(
                          fontSize: 11.0,
                          fontFamily: 'monospace',
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
