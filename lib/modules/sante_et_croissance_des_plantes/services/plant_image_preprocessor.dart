import 'dart:math' as math;
import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// Plantulus Doctor, revision ee2cb607. NHWC, RGB, batch of one.
/// The network normalizes its own input. Never divide these bytes by 255.
class PlantImagePreprocessor {
  const PlantImagePreprocessor();

  static const side = 224;
  static const _stored = 256;
  static const _offset = (_stored - side) ~/ 2;
  static const shape = [1, side, side, 3];
  static const elements = side * side * 3;

  Float32List prepare(Uint8List bytes) {
    if (bytes.isEmpty) throw const FormatException('Image vide.');
    final source = _decode(bytes);
    final oriented = source.exif.imageIfd.hasOrientation
        ? img.bakeOrientation(source)
        : source;
    final rgb = oriented.getBytes(order: img.ChannelOrder.rgb);
    final w = oriented.width, h = oriented.height;
    final length = math.min(w, h);
    // ImageOps.fit: sample the centred square with bicubic filtering.
    // Only evaluate the inner 224 pixels of the 256-pixel intermediate.
    final horizontal = _axis(w, length);
    final vertical = _axis(h, length);
    const stride = side * 3;
    final intermediate = Uint8List(h * stride);
    for (var y = vertical.first.start; y < vertical.last.end; y++) {
      for (var x = 0; x < side; x++) {
        final kernel = horizontal[x];
        kernel.write(rgb, (y * w + kernel.start) * 3, 3, intermediate,
            y * stride + x * 3);
      }
    }
    final output = Float32List(elements);
    for (var y = 0; y < side; y++) {
      final kernel = vertical[y];
      for (var x = 0; x < side; x++) {
        kernel.write(intermediate, kernel.start * stride + x * 3, stride,
            output, y * stride + x * 3);
      }
    }
    return output;
  }

  img.Image _decode(Uint8List bytes) {
    try {
      final decoder = img.findDecoderForData(bytes);
      final info = decoder?.startDecode(bytes);
      if (info == null ||
          info.width < 1 ||
          info.height < 1 ||
          info.width * info.height > 24000000 ||
          math.max(info.width, info.height) > 16384) {
        throw const FormatException(
            'Image illisible ou dimensions non prises en charge.');
      }
      final image = decoder!.decodeFrame(0);
      if (image == null) throw const FormatException('Image invalide.');
      if (image.hasAlpha && !image.any((p) => p.a > 0)) {
        throw const FormatException('Image entièrement transparente.');
      }
      return image.format == img.Format.uint8
          ? image
          : image.convert(format: img.Format.uint8);
    } on FormatException {
      rethrow;
    } catch (_) {
      throw const FormatException('Image invalide.');
    }
  }

  List<_Kernel> _axis(int extent, int length) {
    final scale = length / _stored;
    final filter = math.max(scale, 1.0);
    return List.generate(side, (i) {
      final center = (extent - length) / 2 + (i + _offset + 0.5) * scale;
      final start = math.max(0, (center - 2 * filter + 0.5).floor());
      final end = math.min(extent, (center + 2 * filter + 0.5).floor());
      final weights = Float64List(end - start);
      var sum = 0.0;
      for (int j = start; j < end; j++) {
        final x = (j + 0.5 - center).abs() / filter;
        final value = x < 1
            ? ((1.5 * x - 2.5) * x * x + 1)
            : x < 2
                ? (((-0.5 * x + 2.5) * x - 4) * x + 2)
                : 0.0;
        weights[j - start] = value;
        sum += value;
      }
      for (var j = 0; j < weights.length; j++) {
        weights[j] /= sum;
      }
      return _Kernel(start, weights);
    });
  }
}

class _Kernel {
  const _Kernel(this.start, this.weights);
  final int start;
  final Float64List weights;
  int get end => start + weights.length;
  void write(Uint8List src, int index, int step, List<num> dest, int offset) {
    double r = 0, g = 0, b = 0;
    for (final weight in weights) {
      r += src[index] * weight;
      g += src[index + 1] * weight;
      b += src[index + 2] * weight;
      index += step;
    }
    if (dest is Uint8List) {
      dest[offset] = r.round().clamp(0, 255);
      dest[offset + 1] = g.round().clamp(0, 255);
      dest[offset + 2] = b.round().clamp(0, 255);
    } else {
      dest[offset] = r.round().clamp(0, 255).toDouble();
      dest[offset + 1] = g.round().clamp(0, 255).toDouble();
      dest[offset + 2] = b.round().clamp(0, 255).toDouble();
    }
  }
}
