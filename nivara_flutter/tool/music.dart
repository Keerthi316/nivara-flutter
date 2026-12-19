import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

void main() {
  for (final track in [0, 1]) {
    final data = ByteData(44 + 16000 * 2 * 24);
    void text(int i, String s) {
      for (final c in s.codeUnits) {
        data.setUint8(i++, c);
      }
    }

    void int32(int i, int n) => data.setUint32(i, n, Endian.little);
    void int16(int i, int n) => data.setInt16(i, n, Endian.little);
    text(0, 'RIFF');
    int32(4, data.lengthInBytes - 8);
    text(8, 'WAVEfmt ');
    int32(16, 16);
    int16(20, 1);
    int16(22, 1);
    int32(24, 16000);
    int32(28, 32000);
    int16(32, 2);
    int16(34, 16);
    text(36, 'data');
    int32(40, data.lengthInBytes - 44);
    final melody = track == 0
        ? [0, 4, 7, 12, 9, 7, 4, 2, 0, 7, 9, 14, 12, 7, 4, 0]
        : [0, 7, 10, 14, 15, 12, 7, 5, 3, 5, 7, 10, 7, 5, 3, 0];
    for (int i = 0; i < 384000; i++) {
      final t = i / 16000, beat = (t / .75).floor();
      double y = 0;
      for (int j = max(0, beat - 4); j <= beat; j++) {
        final x = t - .75 * j;
        final f = (track == 0 ? 261.63 : 196) * pow(2, melody[j % 16] / 12);
        y +=
            (sin(2 * pi * f * x) +
                .25 * sin(4 * pi * f * x) +
                .35 * sin(pi * f * x)) *
            exp(-2 * x) *
            min(1, x * 35);
      }
      int16(44 + i * 2, (y * 8300 * min(1, 24 - t)).round());
    }
    File('assets/$track.wav').writeAsBytesSync(data.buffer.asUint8List());
  }
}
