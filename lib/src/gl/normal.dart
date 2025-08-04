import 'package:quickstart/src/core/error.dart';
import 'package:quickstart/src/gl/context.dart';
import 'package:quickstart/src/gl/program.dart';
import 'package:quickstart/src/gl/utils.dart';
import 'package:quickstart/src/gl/vertex.dart';
import 'package:quickstart/src/util/converter.dart';

import 'package:web/web.dart';

final class Normals {
  const Normals({
    required this.data,
    required this.glBuffer,
  });

  final List<double> data;
  final WebGLBuffer glBuffer;
}

final class NormalUtils extends BaseUtils {
  const NormalUtils({
    required super.glContext,
    required this.programUtils,
  });

  final ProgramUtils programUtils;

  Normals createNormals(List<double> data, VertexMode mode) {
    final length = data.length;
    assert(length != 0, 'Normal data cannot be empty.');

    final size = mode == VertexMode.d2 ? 2 : 3;
    if (length % size != 0) {
      throw NormalError(
        message: 'Invalid number of normals per mode',
        data: data,
        mode: mode,
      );
    }

    final glBuffer = glContext.createBuffer();
    if (glBuffer == null) {
      cleanUpBuffer(glBuffer);

      throw NormalError(
        message: 'Creating buffer failed',
        data: data,
        mode: mode,
      );
    }

    final location = programUtils.getAttributeLocation(
      ProgramAttributes.aNormal,
    );
    glContext.enableVertexAttribArray(location);
    glContext.bindBuffer(Context.ARRAY_BUFFER, glBuffer);

    glContext.bufferData(
      Context.ARRAY_BUFFER,
      toFloatArray(data),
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

    return Normals(data: data, glBuffer: glBuffer);
  }
}
