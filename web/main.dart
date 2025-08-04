import 'package:quickstart/src/gl/context.dart';
import 'package:quickstart/src/scene/scene.dart';
import 'package:quickstart/src/util/log.dart';
import 'package:web/web.dart';

Future<void> main() async {
  final canvas = document.querySelector('#gl_context') as HTMLCanvasElement;

  final glContext = canvas.getContext('webgl2') as Context?;
  if (glContext == null) {
    logE('No webgl2 context found / supported');
    return;
  }

  final scene = Scene(glContext);

  await scene.init();
  scene.start();
}
