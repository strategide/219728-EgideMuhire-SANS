import 'dart:math' as math;

final class Vec2 {
  const Vec2.zero() : this(x: 0, y: 0);

  const Vec2.val(double val) : this(x: val, y: val);

  const Vec2({
    required this.x,
    required this.y,
  });

  final double x;
  final double y;

  Vec2 clone() => Vec2(x: x, y: y);

  Vec2 operator +(Vec2 other) {
    return Vec2(x: x + other.x, y: y + other.y);
  }

  Vec2 operator -(Vec2 other) {
    return Vec2(x: x - other.x, y: y - other.y);
  }

  Vec2 operator *(Matrix2D mat) {
    final newX = x * mat.data[0] + y * mat.data[1] + mat.data[2];
    final newY = x * mat.data[3] + y * mat.data[4] + mat.data[5];
    return Vec2(x: newX, y: newY);
  }

  Vec2 normalize() {
    final length = math.sqrt(x * x + y * y);
    return Vec2(x: x / length, y: y / length);
  }

  @override
  String toString() => '[ $x, $y ]';

  @override
  bool operator ==(Object other) {
    return other is Vec2 && other.x == x && other.y == y;
  }

  @override
  int get hashCode => Object.hash(x, y);
}

final class Vec3 {
  const Vec3.zero() : this(x: 0, y: 0, z: 0);

  const Vec3.val(double val) : this(x: val, y: val, z: val);

  const Vec3({
    required this.x,
    required this.y,
    required this.z,
  });

  final double x;
  final double y;
  final double z;

  Vec3 clone() => Vec3(x: x, y: y, z: z);

  Vec3 operator +(Vec3 other) {
    return Vec3(x: x + other.x, y: y + other.y, z: z + other.z);
  }

  Vec3 operator -(Vec3 other) {
    return Vec3(x: x - other.x, y: y - other.y, z: z - other.z);
  }

  Vec3 operator *(Matrix3D mat) {
    // dart format off
    final newX = x * mat.data[0] + y * mat.data[1] + z * mat.data[2] + mat.data[3];
    final newY = x * mat.data[4] + y * mat.data[5] + z * mat.data[6] + mat.data[7];
    final newZ = x * mat.data[8] + y * mat.data[9] + z * mat.data[10] + mat.data[11];
    // dart format on
    return Vec3(x: newX, y: newY, z: newZ);
  }

  Vec3 mul(double val) => Vec3(x: x * val, y: y * val, z: z * val);

  Vec3 normalize() {
    final length = math.sqrt(x * x + y * y + z * z);
    return Vec3(x: x / length, y: y / length, z: z / length);
  }

  @override
  String toString() => '[ $x, $y, $z ]';

  @override
  bool operator ==(Object other) {
    return other is Vec3 && other.x == x && other.y == y && other.z == z;
  }

  @override
  int get hashCode => Object.hash(x, y, z);
}

final class Matrix2D {
  const Matrix2D.identity()
    : this(const <double>[
        // dart format off
        1, 0, 0,
        0, 1, 0,
        0, 0, 1,
        // dart format on
      ]);

  const Matrix2D.zero()
    : this(const <double>[
        // dart format off
        0, 0, 0,
        0, 0, 0,
        0, 0, 0,
        // dart format on
      ]);

  Matrix2D.translateVec(Vec2 vec) : this.translate(x: vec.x, y: vec.y);

  Matrix2D.translate({double x = 0, double y = 0})
    : this(<double>[
        // dart format off
        1, 0, 0,
        0, 1, 0,
        x, y, 1,
        // dart format on
      ]);

  static Matrix2D rotate(double angle) {
    final radians = _toRadians(angle);
    final s = math.sin(radians);
    final c = math.cos(radians);
    return Matrix2D(<double>[
      // dart format off
      c, -s, 0,
      s, c, 0,
      0, 0, 1,
      // dart format on
    ]);
  }

  Matrix2D.scale({double x = 1, double y = 1})
    : this(<double>[
        // dart format off
        x, 0, 0,
        0, y, 0,
        0, 0, 1,
        // dart format on
      ]);

  Matrix2D.projection({required double width, required double height})
    : this(<double>[
        // dart format off
        2  / width, 0, 0,
        0, 2 / height, 0,
        -1, 1, 1,
        // dart format on
      ]);

  const Matrix2D(this.data);

  final List<double> data;

  Matrix2D operator *(Matrix2D other) {
    // dart format off
    // column-major order
    final a1 = data[0] * other.data[0] + data[3] * other.data[1] + data[6] * other.data[2];
    final b1 = data[1] * other.data[0] + data[4] * other.data[1] + data[7] * other.data[2];
    final c1 = data[2] * other.data[0] + data[5] * other.data[1] + data[8] * other.data[2];

    final a2 = data[0] * other.data[3] + data[3] * other.data[4] + data[6] * other.data[5];
    final b2 = data[1] * other.data[3] + data[4] * other.data[4] + data[7] * other.data[5];
    final c2 = data[2] * other.data[3] + data[5] * other.data[4] + data[8] * other.data[5];

    final a3 = data[0] * other.data[6] + data[3] * other.data[7] + data[6] * other.data[8];
    final b3 = data[1] * other.data[6] + data[4] * other.data[7] + data[7] * other.data[8];
    final c3 = data[2] * other.data[6] + data[5] * other.data[7] + data[8] * other.data[8];

    return Matrix2D(<double>[
      a1, b1, c1, 
      a2, b2, c2, 
      a3, b3, c3, 
    ]);
    // dart format on
  }

  Vec2 mulVec(Vec2 vec) => vec * this;

  @override
  String toString() {
    String output = '\n';

    output += '[ ${data[0]}, ${data[1]}, ${data[2]} ]\n';
    output += '[ ${data[3]}, ${data[4]}, ${data[5]} ]\n';
    output += '[ ${data[6]}, ${data[7]}, ${data[8]} ]';

    return output;
  }

  @override
  bool operator ==(Object other) {
    return other is Matrix2D && data == other.data;
  }

  @override
  int get hashCode => Object.hashAll(data);
}

final class Matrix3D {
  const Matrix3D.identity()
    : this(const <double>[
        // dart format off
        1, 0, 0, 0,
        0, 1, 0, 0,
        0, 0, 1, 0,
        0, 0, 0, 1,
        // dart format on
      ]);

  const Matrix3D.zero()
    : this(const <double>[
        // dart format off
        0, 0, 0, 0,
        0, 0, 0, 0,
        0, 0, 0, 0,
        0, 0, 0, 0,
        // dart format on
      ]);

  Matrix3D.translateVec(Vec3 vec)
    : this.translate(x: vec.x, y: vec.y, z: vec.z);

  Matrix3D.translate({double x = 0, double y = 0, double z = 0})
    : this(<double>[
        // dart format off
        1, 0, 0, 0,
        0, 1, 0, 0,
        0, 0, 1, 0,
        x, y, z, 1,
        // dart format on
      ]);

  static Matrix3D rotate({double? angleX, double? angleY, double? angleZ}) {
    var matrix = Matrix3D.identity();

    if (angleX != null) {
      matrix = rotateX(angleX) * matrix;
    }

    if (angleY != null) {
      matrix = rotateY(angleY) * matrix;
    }

    if (angleZ != null) {
      matrix = rotateZ(angleZ) * matrix;
    }

    return matrix;
  }

  static Matrix3D rotateX(double angle) {
    final radians = _toRadians(angle);
    final s = math.sin(radians);
    final c = math.cos(radians);
    final data = <double>[
      // dart format off
        1,  0, 0, 0,
        0,  c, s, 0,
        0, -s, c, 0,
        0,  0, 0, 1,
        // dart format on
    ];
    return Matrix3D(data);
  }

  static Matrix3D rotateY(double angle) {
    final radians = _toRadians(angle);
    final s = math.sin(radians);
    final c = math.cos(radians);
    final data = <double>[
      // dart format off
        c, 0, -s, 0,
        0, 1,  0, 0,
        s, 0,  c, 0,
        0, 0,  0, 1,
        // dart format on
    ];
    return Matrix3D(data);
  }

  static Matrix3D rotateZ(double angle) {
    final radians = _toRadians(angle);
    final s = math.sin(radians);
    final c = math.cos(radians);
    final data = <double>[
      // dart format off
         c, s, 0, 0,
        -s, c, 0, 0,
         0, 0, 1, 0,
         0, 0, 0, 1,
        // dart format on
    ];
    return Matrix3D(data);
  }

  static Matrix3D rotateVec(Vec3 vec) =>
      rotate(angleX: vec.x, angleY: vec.y, angleZ: vec.z);

  Matrix3D.scale({double x = 1, double y = 1, double z = 1})
    : this(<double>[
        // dart format off
        x, 0, 0, 0,
        0, y, 0, 0,
        0, 0, z, 0,
        0, 0, 0, 1,
        // dart format on
      ]);

  Matrix3D.scaleVec(Vec3 vec) : this.scale(x: vec.x, y: vec.y, z: vec.z);

  Matrix3D.projection({
    required double left,
    required double right,
    required double top,
    required double bottom,
    double near = 1000,
    double far = -1000,
  }) : this(<double>[
         // dart format off
        2  / (right - left), 0, 0, 0,
        0, 2 / (top - bottom), 0, 0,
        0, 0, 2 / (near - far), 0,
        (left + right) / (left - right), 
        (bottom + top) / (bottom - top),
        (near + far) / (near - far), 1
        // -1, -1, 0, 1,
        // dart format on
       ]);

  const Matrix3D(this.data);

  final List<double> data;

  Matrix3D operator *(Matrix3D other) {
    // dart format off
    var a00 = data[0 * 4 + 0];
    var a01 = data[0 * 4 + 1];
    var a02 = data[0 * 4 + 2];
    var a03 = data[0 * 4 + 3];
    var a10 = data[1 * 4 + 0];
    var a11 = data[1 * 4 + 1];
    var a12 = data[1 * 4 + 2];
    var a13 = data[1 * 4 + 3];
    var a20 = data[2 * 4 + 0];
    var a21 = data[2 * 4 + 1];
    var a22 = data[2 * 4 + 2];
    var a23 = data[2 * 4 + 3];
    var a30 = data[3 * 4 + 0];
    var a31 = data[3 * 4 + 1];
    var a32 = data[3 * 4 + 2];
    var a33 = data[3 * 4 + 3];

    var b00 = other.data[0 * 4 + 0];
    var b01 = other.data[0 * 4 + 1];
    var b02 = other.data[0 * 4 + 2];
    var b03 = other.data[0 * 4 + 3];
    var b10 = other.data[1 * 4 + 0];
    var b11 = other.data[1 * 4 + 1];
    var b12 = other.data[1 * 4 + 2];
    var b13 = other.data[1 * 4 + 3];
    var b20 = other.data[2 * 4 + 0];
    var b21 = other.data[2 * 4 + 1];
    var b22 = other.data[2 * 4 + 2];
    var b23 = other.data[2 * 4 + 3];
    var b30 = other.data[3 * 4 + 0];
    var b31 = other.data[3 * 4 + 1];
    var b32 = other.data[3 * 4 + 2];
    var b33 = other.data[3 * 4 + 3];

    return Matrix3D(<double>[
      b00 * a00 + b01 * a10 + b02 * a20 + b03 * a30,
      b00 * a01 + b01 * a11 + b02 * a21 + b03 * a31,
      b00 * a02 + b01 * a12 + b02 * a22 + b03 * a32,
      b00 * a03 + b01 * a13 + b02 * a23 + b03 * a33,
      b10 * a00 + b11 * a10 + b12 * a20 + b13 * a30,
      b10 * a01 + b11 * a11 + b12 * a21 + b13 * a31,
      b10 * a02 + b11 * a12 + b12 * a22 + b13 * a32,
      b10 * a03 + b11 * a13 + b12 * a23 + b13 * a33,
      b20 * a00 + b21 * a10 + b22 * a20 + b23 * a30,
      b20 * a01 + b21 * a11 + b22 * a21 + b23 * a31,
      b20 * a02 + b21 * a12 + b22 * a22 + b23 * a32,
      b20 * a03 + b21 * a13 + b22 * a23 + b23 * a33,
      b30 * a00 + b31 * a10 + b32 * a20 + b33 * a30,
      b30 * a01 + b31 * a11 + b32 * a21 + b33 * a31,
      b30 * a02 + b31 * a12 + b32 * a22 + b33 * a32,
      b30 * a03 + b31 * a13 + b32 * a23 + b33 * a33,
    ]);

    /*
    // column-major order
    final a1 = data[0] * other.data[0] + data[4] * other.data[1] + data[8] * other.data[2] + data[12] * other.data[3];
    final b1 = data[1] * other.data[0] + data[5] * other.data[1] + data[9] * other.data[2] + data[13] * other.data[3];
    final c1 = data[2] * other.data[0] + data[6] * other.data[1] + data[10] * other.data[2] + data[14] * other.data[3];
    final d1 = data[3] * other.data[0] + data[7] * other.data[1] + data[11] * other.data[2] + data[15] * other.data[3];

    final a2 = data[0] * other.data[4] + data[4] * other.data[5] + data[8] * other.data[6] + data[12] * other.data[7];
    final b2 = data[1] * other.data[4] + data[5] * other.data[5] + data[9] * other.data[6] + data[13] * other.data[7];
    final c2 = data[2] * other.data[4] + data[6] * other.data[5] + data[10] * other.data[6] + data[14] * other.data[7];
    final d2 = data[3] * other.data[4] + data[7] * other.data[5] + data[11] * other.data[6] + data[15] * other.data[7];

    final a3 = data[0] * other.data[8] + data[4] * other.data[9] + data[8] * other.data[10] + data[12] * other.data[11];
    final b3 = data[1] * other.data[8] + data[5] * other.data[9] + data[9] * other.data[10] + data[13] * other.data[11];
    final c3 = data[2] * other.data[8] + data[6] * other.data[9] + data[10] * other.data[10] + data[14] * other.data[11];
    final d3 = data[3] * other.data[8] + data[7] * other.data[9] + data[11] * other.data[10] + data[15] * other.data[11];

    final a4 = data[0] * other.data[12] + data[4] * other.data[13] + data[8] * other.data[14] + data[12] * other.data[15];
    final b4 = data[1] * other.data[12] + data[5] * other.data[13] + data[9] * other.data[14] + data[13] * other.data[15];
    final c4 = data[2] * other.data[12] + data[6] * other.data[13] + data[10] * other.data[14] + data[14] * other.data[15];
    final d4 = data[3] * other.data[12] + data[7] * other.data[13] + data[11] * other.data[14] + data[15] * other.data[15];

    return Matrix3D(<double>[
      a1, b1, c1, d1, 
      a2, b2, c2, d2, 
      a3, b3, c3, d3, 
      a4, b4, c4, d4, 
    ]);*/
    // dart format on
  }

  Matrix3D inverse() {
    /*
      m00, m01, m02, m03,
      m10, m11, m12, m13,
      m20, m21, m22, m23,
      m30, m31, m32, m33,
    */
    final m00 = data[0];
    final m01 = data[1];
    final m02 = data[2];
    final m03 = data[3];

    final m10 = data[4];
    final m11 = data[5];
    final m12 = data[6];
    final m13 = data[7];

    final m20 = data[8];
    final m21 = data[9];
    final m22 = data[10];
    final m23 = data[11];

    final m30 = data[12];
    final m31 = data[13];
    final m32 = data[14];
    final m33 = data[15];

    final tmp_0 = m22 * m33;
    final tmp_1 = m32 * m23;
    final tmp_2 = m12 * m33;
    final tmp_3 = m32 * m13;
    final tmp_4 = m12 * m23;
    final tmp_5 = m22 * m13;
    final tmp_6 = m02 * m33;
    final tmp_7 = m32 * m03;
    final tmp_8 = m02 * m23;
    final tmp_9 = m22 * m03;
    final tmp_10 = m02 * m13;
    final tmp_11 = m12 * m03;
    final tmp_12 = m20 * m31;
    final tmp_13 = m30 * m21;
    final tmp_14 = m10 * m31;
    final tmp_15 = m30 * m11;
    final tmp_16 = m10 * m21;
    final tmp_17 = m20 * m11;
    final tmp_18 = m00 * m31;
    final tmp_19 = m30 * m01;
    final tmp_20 = m00 * m21;
    final tmp_21 = m20 * m01;
    final tmp_22 = m00 * m11;
    final tmp_23 = m10 * m01;

    final t0 =
        (tmp_0 * m11 + tmp_3 * m21 + tmp_4 * m31) -
        (tmp_1 * m11 + tmp_2 * m21 + tmp_5 * m31);
    final t1 =
        (tmp_1 * m01 + tmp_6 * m21 + tmp_9 * m31) -
        (tmp_0 * m01 + tmp_7 * m21 + tmp_8 * m31);
    final t2 =
        (tmp_2 * m01 + tmp_7 * m11 + tmp_10 * m31) -
        (tmp_3 * m01 + tmp_6 * m11 + tmp_11 * m31);
    final t3 =
        (tmp_5 * m01 + tmp_8 * m11 + tmp_11 * m21) -
        (tmp_4 * m01 + tmp_9 * m11 + tmp_10 * m21);

    final d = 1.0 / (m00 * t0 + m10 * t1 + m20 * t2 + m30 * t3);

    return Matrix3D(<double>[
      d * t0,
      d * t1,
      d * t2,
      d * t3,
      d *
          ((tmp_1 * m10 + tmp_2 * m20 + tmp_5 * m30) -
              (tmp_0 * m10 + tmp_3 * m20 + tmp_4 * m30)),
      d *
          ((tmp_0 * m00 + tmp_7 * m20 + tmp_8 * m30) -
              (tmp_1 * m00 + tmp_6 * m20 + tmp_9 * m30)),
      d *
          ((tmp_3 * m00 + tmp_6 * m10 + tmp_11 * m30) -
              (tmp_2 * m00 + tmp_7 * m10 + tmp_10 * m30)),
      d *
          ((tmp_4 * m00 + tmp_9 * m10 + tmp_10 * m20) -
              (tmp_5 * m00 + tmp_8 * m10 + tmp_11 * m20)),
      d *
          ((tmp_12 * m13 + tmp_15 * m23 + tmp_16 * m33) -
              (tmp_13 * m13 + tmp_14 * m23 + tmp_17 * m33)),
      d *
          ((tmp_13 * m03 + tmp_18 * m23 + tmp_21 * m33) -
              (tmp_12 * m03 + tmp_19 * m23 + tmp_20 * m33)),
      d *
          ((tmp_14 * m03 + tmp_19 * m13 + tmp_22 * m33) -
              (tmp_15 * m03 + tmp_18 * m13 + tmp_23 * m33)),
      d *
          ((tmp_17 * m03 + tmp_20 * m13 + tmp_23 * m23) -
              (tmp_16 * m03 + tmp_21 * m13 + tmp_22 * m23)),
      d *
          ((tmp_14 * m22 + tmp_17 * m32 + tmp_13 * m12) -
              (tmp_16 * m32 + tmp_12 * m12 + tmp_15 * m22)),
      d *
          ((tmp_20 * m32 + tmp_12 * m02 + tmp_19 * m22) -
              (tmp_18 * m22 + tmp_21 * m32 + tmp_13 * m02)),
      d *
          ((tmp_18 * m12 + tmp_23 * m32 + tmp_15 * m02) -
              (tmp_22 * m32 + tmp_14 * m02 + tmp_19 * m12)),
      d *
          ((tmp_22 * m22 + tmp_16 * m02 + tmp_21 * m12) -
              (tmp_20 * m12 + tmp_23 * m22 + tmp_17 * m02)),
    ]);
  }

  Vec3 mulVec(Vec3 vec) => vec * this;

  @override
  String toString() {
    String output = '\n';

    output += '[ ${data[0]}, ${data[1]}, ${data[2]}, ${data[3]} ]\n';
    output += '[ ${data[4]}, ${data[5]}, ${data[6]}, ${data[7]} ]\n';
    output += '[ ${data[8]}, ${data[9]}, ${data[10]}, ${data[11]} ]\n';
    output += '[ ${data[12]}, ${data[13]}, ${data[14]}, ${data[15]} ]\n';

    return output;
  }

  @override
  bool operator ==(Object other) {
    return other is Matrix3D && data == other.data;
  }

  @override
  int get hashCode => Object.hashAll(data);
}

double _toRadians(double angle) => angle * math.pi / 180.0;
