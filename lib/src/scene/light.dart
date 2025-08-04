import 'package:quickstart/src/gl/math.dart';

final class Light {
  Light([this.direction = LightDirection.right]);

  Vec3 direction;

  void update(double delta) {
  }
}

final class LightDirection {
  static const top = Vec3(x: 0, y: 1, z: 0);
  static const bottom = Vec3(x: 0, y: -1, z: 0);
  static const left = Vec3(x: -1, y: 0, z: 0);
  static const right = Vec3(x: 1, y: 0, z: 0);
  static const front = Vec3(x: 0, y: 0, z: 1);
  static const back = Vec3(x: 0, y: 0, z: -1);

  static Vec3 fromValues(List<Vec3> values) {
    return values.fold(Vec3.zero(), (prev, next) => prev + next);
  }
}
