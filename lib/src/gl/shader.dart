import 'dart:js_interop';

import 'package:http/http.dart' as http;
import 'package:quickstart/src/core/error.dart';
import 'package:quickstart/src/gl/context.dart';
import 'package:quickstart/src/gl/utils.dart';
import 'package:web/web.dart';

enum ShaderType {
  vertex('VERTEX'),
  fragment('FRAGMENT');

  const ShaderType(this.value);

  final String value;

  @override
  String toString() => value;
}

final class Shader {
  const Shader({
    required this.source,
    required this.glShader,
    required this.type,
  });

  final String source;
  final WebGLShader glShader;
  final ShaderType type;
}

const _vertexShaderPath = 'raw/vertex.glsl';
const _fragmentShaderPath = 'raw/fragment.glsl';

final class ShaderUtils extends BaseUtils {
  const ShaderUtils({required super.glContext});

  Future<Shader> createVertexShader() async {
    final uri = Uri(path: _vertexShaderPath);
    final response = await http.get(uri);
    final source = response.body;

    return _createShader(ShaderType.vertex, source);
  }

  Future<Shader> createFragmentShader() async {
    final uri = Uri(path: _fragmentShaderPath);
    final response = await http.get(uri);
    final source = response.body;

    return _createShader(ShaderType.fragment, source);
  }

  Future<Shader> _createShader(ShaderType type, String source) async {
    final glType = type == ShaderType.vertex
        ? Context.VERTEX_SHADER
        : Context.FRAGMENT_SHADER;

    WebGLShader? glShader = glContext.createShader(glType);
    if (glShader == null) {
      cleanUpShader(glShader);

      throw ShaderError(
        message: 'Creating shader failed: null',
        source: source,
        type: type,
      );
    }

    glContext.shaderSource(glShader, source);
    glContext.compileShader(glShader);

    final compiled = glContext.getShaderParameter(
      glShader,
      Context.COMPILE_STATUS,
    );

    if (compiled == null || compiled == false.toJS) {
      final info = glContext.getShaderInfoLog(glShader);
      cleanUpShader(glShader);

      throw ShaderError(
        message: 'Compiling shader failed: $info',
        source: source,
        type: type,
      );
    }

    return Shader(
      source: source,
      glShader: glShader,
      type: type,
    );
  }
}
