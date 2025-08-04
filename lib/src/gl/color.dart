import 'package:quickstart/src/core/error.dart';
import 'package:quickstart/src/gl/context.dart';
import 'package:quickstart/src/gl/program.dart';
import 'package:quickstart/src/gl/utils.dart';
import 'package:quickstart/src/gl/vertex.dart';
import 'package:quickstart/src/util/converter.dart';
import 'package:web/web.dart';

typedef Color = (int, int, int, int);

final class Colors {
  final List<Color> colors;
  final WebGLBuffer glBuffer;
  final int count;

  const Colors({
    required this.colors,
    required this.glBuffer,
    required this.count,
  });
}

final class ColorUtils extends BaseUtils {
  const ColorUtils({
    required super.glContext,
    required this.programUtils,
  });

  final ProgramUtils programUtils;

  Colors createColors(List<Color> colors, VertexMode mode) {
    final size = mode == VertexMode.d2 ? 3 : 4;
    final length = colors.length * size;

    assert(length != 0, 'Colors cannot be empty');

    if (length % size != 0) {
      throw ColorError(
        message: 'Invalid number of colors per mode',
        colors: colors,
        mode: mode,
      );
    }

    final glBuffer = glContext.createBuffer();
    if (glBuffer == null) {
      cleanUpBuffer(glBuffer);

      throw ColorError(
        message: 'Creating buffer failed',
        colors: colors,
        mode: mode,
      );
    }

    final location = programUtils.getAttributeLocation(
      ProgramAttributes.aColor,
    );
    glContext.enableVertexAttribArray(location);
    glContext.bindBuffer(Context.ARRAY_BUFFER, glBuffer);

    List<int> elements = colors
        .expand((it) => <int>[it.$1, it.$2, it.$3, it.$4])
        .toList();

    glContext.bufferData(
      Context.ARRAY_BUFFER,
      toIntArray(elements),
      Context.STATIC_DRAW,
    );

    final type = Context.UNSIGNED_BYTE;
    const normalized = true;
    const stride = 0;
    const offset = 0;

    glContext.vertexAttribPointer(
      location,
      size,
      type,
      normalized,
      stride,
      offset,
    );

    // glContext.bindBuffer(Context.ARRAY_BUFFER, null);
    // glContext.bindVertexArray(null);

    return Colors(
      colors: colors,
      glBuffer: glBuffer,
      count: (length / size).toInt(),
    );
  }
}
