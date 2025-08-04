import 'package:quickstart/src/gl/math.dart';
import 'package:quickstart/src/gl/normal.dart';
import 'package:quickstart/src/gl/vertex.dart';
import 'package:quickstart/src/scene/scene.dart';

abstract class SceneObject {
  late Vertices vertices;
  late Normals normals;
  late Transform transform;

  void init(Scene scene);

  void update(double delta);
}

final class Transform {
  Vec3 translation = Vec3.zero();
  Vec3 rotation = Vec3.zero();
  Vec3 scaling = Vec3.val(1);

  void reset() {
    translation = Vec3.zero();
    rotation = Vec3.zero();
    scaling = Vec3.val(1);
  }
}
