import 'package:quickstart/src/gl/context.dart';
import 'package:quickstart/src/util/log.dart';
import 'package:web/web.dart';

abstract class BaseUtils with Loggable {
  const BaseUtils({required this.glContext});

  final Context glContext;

  void cleanUpShader(WebGLShader? glShader) {
    i('Cleaning up glShader...');
    glContext.deleteShader(glShader);
  }

  void cleanUpProgram(WebGLProgram? glProgram) {
    i('Cleaning up glProgram...');
    glContext.deleteProgram(glProgram);
  }

  void cleanUpBuffer(WebGLBuffer? glBuffer) {
    i('Cleaning up glBuffer...');
    glContext.deleteBuffer(glBuffer);
  }

  void cleanUpVertexArray(WebGLVertexArrayObject? glVertexArray) {
    i('Cleaning up glVertexArray...');
    glContext.deleteVertexArray(glVertexArray);
  }
}