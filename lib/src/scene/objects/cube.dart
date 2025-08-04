import 'package:quickstart/src/gl/math.dart';
import 'package:quickstart/src/gl/normal.dart';
import 'package:quickstart/src/gl/vertex.dart';
import 'package:quickstart/src/scene/object.dart';
import 'package:quickstart/src/scene/scene.dart';
import 'package:quickstart/src/util/log.dart';

class Cube extends SceneObject {
  static const _size = 200.0;

  @override
  void init(Scene scene) {
    const positions = <double>[
      // dart format off
      // front
      _size, _size, 0,
      0,     _size, 0,
      0,     0,     0, 
      0,     0,     0, 
      _size, 0,     0,
      _size, _size, 0,

      // right
      _size, _size, _size,
      _size, _size, 0,
      _size, 0,     0,
      _size, 0,     0,
      _size, 0,     _size,
      _size, _size, _size,
      
      // top
      _size, _size, _size,
      0,     _size, _size,
      0,     _size, 0,
      0,     _size, 0,
      _size, _size, 0,
      _size, _size, _size,

      // left
      0, _size, 0,
      0, _size, _size,
      0, 0,     _size, 
      0, 0,     _size, 
      0, 0,     0, 
      0, _size, 0, 

      // bottom
      _size, 0, 0,
      0,     0, 0,
      0,     0, _size,
      0,     0, _size,
      _size, 0, _size,
      _size, 0, 0,

      // back
      0,     _size, _size,
      _size, _size, _size,
      _size, 0,     _size,
      _size, 0,     _size,
      0,     0,     _size,
      0,     _size, _size,
      // dart format on
    ];

    vertices = scene.vertexUtils.createVertices(positions, VertexMode.d3);
    const normalData = <double>[
      // dart format off
      // front
      0, 0, 1,
      0, 0, 1,
      0, 0, 1,
      0, 0, 1,
      0, 0, 1,
      0, 0, 1,

      // right
      1, 0, 0,
      1, 0, 0,
      1, 0, 0,
      1, 0, 0,
      1, 0, 0,
      1, 0, 0,
      
      // top
      0, 1, 0,
      0, 1, 0,
      0, 1, 0,
      0, 1, 0,
      0, 1, 0,
      0, 1, 0,

      // left
      -1, 0, 0,
      -1, 0, 0,
      -1, 0, 0,
      -1, 0, 0,
      -1, 0, 0,
      -1, 0, 0,

      // bottom
      0, -1, 0,
      0, -1, 0,
      0, -1, 0,
      0, -1, 0,
      0, -1, 0,
      0, -1, 0,
      
      // back
      0, 0, -1,
      0, 0, -1,
      0, 0, -1,
      0, 0, -1,
      0, 0, -1,
      0, 0, -1,
      // dart format on
    ];
    normals = scene.normalUtils.createNormals(normalData, VertexMode.d3);
    
    /*
    colors = scene.colorUtils.createColors([
      // dart format off
      /*
        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 
        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 

        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 
        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 

        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 
        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 

        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 
        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 

        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 
        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 

        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 
        (0, 170, 255, 255), (0, 170, 255, 255), (0, 170, 255, 255), 
      */
        (255, 0, 0, 255), (255, 0, 0, 255), (255, 0, 0, 255), 
        (255, 0, 0, 255), (255, 0, 0, 255), (255, 0, 0, 255), 

        (0, 255, 0, 255), (0, 255, 0, 255), (0, 255, 0, 255), 
        (0, 255, 0, 255), (0, 255, 0, 255), (0, 255, 0, 255), 

        (0, 0, 255, 255), (0, 0, 255, 255), (0, 0, 255, 255), 
        (0, 0, 255, 255), (0, 0, 255, 255), (0, 0, 255, 255), 

        (255, 255, 0, 255), (255, 255, 0,255), (255, 255, 0, 255), 
        (255, 255, 0, 255), (255, 255, 0,255), (255, 255, 0, 255), 

        (255, 0, 255, 255), (255, 0, 255, 255), (255, 0, 255, 255), 
        (255, 0, 255, 255), (255, 0, 255, 255), (255, 0, 255, 255), 

        (0, 255, 255, 255), (0, 255, 255, 255), (0, 255, 255, 255), 
        (0, 255, 255, 255), (0, 255, 255, 255), (0, 255, 255, 255), 
      // dart format on
    ], VertexMode.d3);
    */

    transform = Transform();
  }

  @override
  void update(double delta) {
    // transform.scaling = transform.scaling.mul(1.1);
    // const angle = Vec3(x: 0, y: 40, z: 0);
    // final factor = angle.mul(delta);
    // transform.rotation += factor;
    transform.translation = Vec3(x: -100, y: -100, z: -100);
  }
}
