import 'package:quickstart/src/gl/color.dart';
import 'package:quickstart/src/gl/shader.dart';
import 'package:quickstart/src/gl/vertex.dart';

const _line = '- - - - - - - - - -';

abstract class BaseError extends Error {
  BaseError({required this.message});

  final String message;
}

class GlError extends BaseError {
  GlError({required super.message});

  @override
  String toString() => message;
}

final class ShaderError extends BaseError {
  ShaderError({
    required super.message,
    required this.source,
    required this.type,
  });

  final String source;
  final ShaderType type;

  @override
  String toString() {
    var output = '\n$_line\n';
    output += '[message]: $message\n';
    output += '[shader-type]: $type\n';
    output += '[shader-source]:\n$source\n';
    output += _line;

    return output;
  }
}

final class ProgramError extends BaseError {
  final Shader vertexShader;
  final Shader fragmentShader;

  ProgramError({
    required super.message,
    required this.vertexShader,
    required this.fragmentShader,
  });

  @override
  String toString() {
    var output = '\n$_line\n';

    output += '[message]: $message\n';
    output += '[vertex-shader-source]:\n${vertexShader.source}\n\n';
    output += '[fragment-shader-source]:\n${fragmentShader.source}\n\n';
    output += _line;

    return output;
  }
}

final class VertexError extends BaseError {
  final List<double> positions;
  final VertexMode mode;

  VertexError({
    required super.message,
    required this.positions,
    required this.mode,
  });

  @override
  String toString() {
    var output = '\n$_line\n';

    output += '[message]: $message\n';
    output += '[positions]: [ ${positions.join(', ')} ]\n';
    output += '[count]: ${positions.length}\n';
    output += '[mode]: ${mode.value}\n';
    output += _line;

    return output;
  }
}

final class ColorError extends BaseError {
  final List<Color> colors;
  final VertexMode mode;

  ColorError({
    required super.message,
    required this.colors,
    required this.mode,
  });

  @override
  String toString() {
    var output = '\n$_line\n';

    output += '[message]: $message\n';
    output += '[colors]: [ ${colors.join(' - ')} ]\n';
    output += '[mode]: ${mode.value}\n';
    output += _line;

    return output;
  }
}

final class NormalError extends BaseError {
  final List<double> data;
  final VertexMode mode;

  NormalError({
    required super.message,
    required this.data,
    required this.mode,
  });

  @override
  String toString() {
    var output = '\n$_line\n';

    output += '[message]: $message\n';
    output += '[data]: [ ${data.join(' - ')} ]\n';
    output += '[mode]: ${mode.value}\n';
    output += _line;

    return output;
  }
}
