import 'dart:js_interop';

import 'package:quickstart/src/core/error.dart';
import 'package:quickstart/src/gl/context.dart';
import 'package:quickstart/src/gl/shader.dart';
import 'package:quickstart/src/gl/utils.dart';
import 'package:web/web.dart';


final class Program {
  const Program(this.glProgram);

  final WebGLProgram glProgram;
}

final class ProgramUtils extends BaseUtils {
  ProgramUtils({required super.glContext});

  late Program program;

  void createProgram(Shader vertexShader, Shader fragmentShader) {
    final glProgram = glContext.createProgram();
    if (glProgram == null) {
     cleanUpProgram(glProgram);

      throw ProgramError(
        message: 'Creating program failed: null',
        vertexShader: vertexShader,
        fragmentShader: fragmentShader,
      );
    }

    glContext.attachShader(glProgram, vertexShader.glShader);
    glContext.attachShader(glProgram, fragmentShader.glShader);
    glContext.linkProgram(glProgram);

    final linked = glContext.getProgramParameter(
      glProgram,
      Context.LINK_STATUS,
    );

    if (linked == null || linked == false.toJS) {
      cleanUpProgram(glProgram);

      throw ProgramError(
        message: 'Linking program failed: $linked',
        vertexShader: vertexShader,
        fragmentShader: fragmentShader,
      );
    }

    program = Program(glProgram);
  }

  void useProgram() {
    glContext.useProgram(program.glProgram);
  }

  int getAttributeLocation(String name) {
    return glContext.getAttribLocation(program.glProgram, name);
  }

  WebGLUniformLocation getUniformLocation(String name) {
    final glLocation = glContext.getUniformLocation(program.glProgram, name);
    if (glLocation == null) {
      throw GlError(message: 'Could not find uniform with name: $name');
    }

    return glLocation;
  }
}

final class ProgramAttributes {
  static final aPosition = 'a_Position';
  static final aColor = 'a_Color';
  static final outColor = 'out_Color';
  static final vNormal = 'v_Normal';
  static final aNormal = 'a_Normal';
}

final class ProgramUniforms {
  static final uWorldViewMatrix = 'u_WorldViewMatrix';
  static final uWorld = 'u_World';
  static final uColor = 'u_Color';
  static final uReverseLightDirection = 'u_ReverseLightDirection';
}

final class ProgramCache {
  ProgramCache(this._programUtils);

  final ProgramUtils _programUtils;
  
  final _attributes = <String, int>{};
  final _uniforms = <String, WebGLUniformLocation>{};

  void loadAttribute(String name) {
    final location = _programUtils.getAttributeLocation(name);
    _attributes[name] = location;
  }

  void loadUniform(String name) {
    final location = _programUtils.getUniformLocation(name);
    _uniforms[name] = location;
  }

  int getAttribute(String name) {
    final location = _attributes[name];

    if (location == null) {
      throw AssertionError('Attribute location [$name] not in cache.');
    }

    return location;
  }

  WebGLUniformLocation getUniform(String name) {
    final location = _uniforms[name];

    if (location == null) {
      throw AssertionError('Uniform location [$name] not in cache.');
    }

    return location;
  }
}
