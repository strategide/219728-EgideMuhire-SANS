import 'package:quickstart/src/gl/math.dart';
import 'package:quickstart/src/scene/object.dart';
import 'package:quickstart/src/scene/scene.dart';

final class Camera extends SceneObject {
  @override
  void init(Scene scene) {
    transform = Transform()
      ..translation = Vec3(
        x: -(scene.screen.doubleWidth / 2),
        y: -(scene.screen.doubleHeight / 2),
        z: 0,
      );
  }

  @override
  void update(double delta) {
    const angle = Vec3(x: 25, y: 15, z: 0);
    final factor = angle.mul(delta);
    final updated = Vec3(
      x: angle.x,
      y: transform.rotation.y + factor.y,
      z: angle.z,
    );
    transform.rotation = updated;
  }

  Matrix3D viewMatrix() {
    final matrix =
        Matrix3D.rotateVec(transform.rotation) *
        Matrix3D.translateVec(transform.translation);
    return matrix.inverse();
  }
}
