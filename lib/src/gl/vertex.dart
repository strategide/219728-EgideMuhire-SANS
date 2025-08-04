import 'package:quickstart/src/core/error.dart';
import 'package:quickstart/src/gl/context.dart';
import 'package:quickstart/src/gl/program.dart';
import 'package:quickstart/src/gl/utils.dart';
import 'package:quickstart/src/util/converter.dart';
import 'package:web/web.dart';

final class Vertices {
  final List<double> positions;
  final WebGLBuffer glBuffer;
  final WebGLVertexArrayObject glVertexArray;
  final int count;

  const Vertices({
    required this.positions,
    required this.glBuffer,
    required this.glVertexArray,
    required this.count,
  });
}

enum VertexMode {
  d2('2D'),
  d3('3D');

  const VertexMode(this.value);

  final String value;

  @override
  String toString() => value;
}

final class VertexUtils extends BaseUtils {
  const VertexUtils({
    required super.glContext,
    required this.programUtils,
  });

  final ProgramUtils programUtils;

  Vertices createVertices(List<double> positions, VertexMode mode) {
    final length = positions.length;
    assert(length != 0, 'Vertices positions cannot be empty');

    final size = mode == VertexMode.d2 ? 2 : 3;
    if (length % size != 0) {
      throw VertexError(
        message: 'Invalid number of vertices per mode',
        positions: positions,
        mode: mode,
      );
    }

    final glBuffer = glContext.createBuffer();
    if (glBuffer == null) {
      cleanUpBuffer(glBuffer);

      throw VertexError(
        message: 'Creating buffer failed',
        positions: positions,
        mode: mode,
      );
    }

    final glVertexArray = glContext.createVertexArray();
    if (glVertexArray == null) {
      cleanUpVertexArray(glVertexArray);

      throw VertexError(
        message: 'Creating vertex array failed',
        positions: positions,
        mode: mode,
      );
    }

    glContext.bindVertexArray(glVertexArray);
    final location = programUtils.getAttributeLocation(
      ProgramAttributes.aPosition,
    );
    glContext.enableVertexAttribArray(location);
    glContext.bindBuffer(Context.ARRAY_BUFFER, glBuffer);

    glContext.bufferData(
      Context.ARRAY_BUFFER,
      toFloatArray(positions),
      Context.STATIC_DRAW,
    );

    final type = Context.FLOAT;
    const normalized = false;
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

    return Vertices(
      positions: positions,
      glBuffer: glBuffer,
      glVertexArray: glVertexArray,
      count: (length / size).toInt(),
    );
  }
}
