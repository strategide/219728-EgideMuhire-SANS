import 'package:quickstart/src/gl/color.dart';
import 'package:quickstart/src/gl/context.dart';
import 'package:quickstart/src/gl/math.dart';
import 'package:quickstart/src/gl/normal.dart';
import 'package:quickstart/src/gl/program.dart';
import 'package:quickstart/src/gl/screen.dart';
import 'package:quickstart/src/gl/shader.dart';
import 'package:quickstart/src/gl/vertex.dart';
import 'package:quickstart/src/scene/camera.dart';
import 'package:quickstart/src/scene/light.dart';
import 'package:quickstart/src/scene/object.dart';
import 'package:quickstart/src/scene/objects/cube.dart';
import 'package:quickstart/src/util/converter.dart';
import 'package:quickstart/src/util/log.dart';

final class Scene with Loggable {
  Scene(this._glContext) {
    _setup();
  }

  final Context _glContext;

  late ShaderUtils _shaderUtils;
  late ProgramUtils _programUtils;
  late VertexUtils vertexUtils;
  late ColorUtils colorUtils;
  late NormalUtils normalUtils;
  late ProgramCache _programCache;

  late Screen screen;

  final List<SceneObject> _objects = [];
  late Camera _camera;
  late Light _light;

  bool _running = false;

  void _setup() {
    _shaderUtils = ShaderUtils(glContext: _glContext);
    _programUtils = ProgramUtils(glContext: _glContext);

    vertexUtils = VertexUtils(
      glContext: _glContext,
      programUtils: _programUtils,
    );

    colorUtils = ColorUtils(
      glContext: _glContext,
      programUtils: _programUtils,
    );

    normalUtils = NormalUtils(
      glContext: _glContext,
      programUtils: _programUtils,
    );

    _programCache = ProgramCache(_programUtils);

    screen = Screen(
      width: _glContext.drawingBufferWidth,
      height: _glContext.drawingBufferHeight,
    );

    _camera = Camera()..init(this);
    // _light = Light(Vec3(x: 0.2, y: 0.8, z: 0.5));
    _light = Light(
      LightDirection.fromValues([
        LightDirection.top,
        LightDirection.right,
        LightDirection.front,
      ])
    );
  }

  Future<void> init() async {
    i('Initializing...');

    i('Loading shaders...');
    final vertexShader = await _shaderUtils.createVertexShader();
    final fragmentShader = await _shaderUtils.createFragmentShader();
    _programUtils.createProgram(vertexShader, fragmentShader);

    _initProgramCache();
    _initData();

    i('→ Initialized.');
  }

  Future<void> start() async {
    if (_running) return;
    _running = true;

    const delay = Duration(milliseconds: 17);

    var time = DateTime.now().millisecondsSinceEpoch;
    double delta = 0.0;
    while (_running) {
      _update(delta);
      _render();
      final now = DateTime.now().millisecondsSinceEpoch;
      final diff = now - time;
      delta = diff / 1000.0;
      time = now;

      await Future.delayed(delay);
    }
  }

  void _initProgramCache() {
    i('Loading shader program cache...');

    _programCache
      ..loadAttribute(ProgramAttributes.aPosition)
      ..loadAttribute(ProgramAttributes.aColor)
      ..loadAttribute(ProgramAttributes.outColor)
      ..loadAttribute(ProgramAttributes.vNormal)
      ..loadAttribute(ProgramAttributes.aNormal)
      ..loadUniform(ProgramUniforms.uWorld)
      ..loadUniform(ProgramUniforms.uWorldViewMatrix)
      ..loadUniform(ProgramUniforms.uColor)
      ..loadUniform(ProgramUniforms.uReverseLightDirection);
  }

  void _initData() {
    i('Initializing data...');
    final cube = Cube()..init(this);
    _objects.add(cube);
  }

  void _renderSetup() {
    _glContext
      ..viewport(0, 0, screen.width, screen.height)
      ..clearColor(0, 0, 0, 0)
      ..clear(Context.COLOR_BUFFER_BIT | Context.DEPTH_BUFFER_BIT)
      ..enable(Context.DEPTH_TEST)
      ..enable(Context.CULL_FACE);

    _programUtils.useProgram();
  }

  void _renderBind(SceneObject object) {
    _glContext.bindVertexArray(object.vertices.glVertexArray);

    var matrix = Matrix3D.projection(
      left: 0,
      right: screen.doubleWidth,
      bottom: 0,
      top: screen.doubleHeight,
    );

    matrix *= _camera.viewMatrix();
    // Cache the above to avoid computations

    // final worldMatrix = Matrix3D.rotateVec(_camera.transform.rotation);

    matrix *= Matrix3D.translateVec(object.transform.translation);
    matrix *= Matrix3D.rotateVec(object.transform.rotation);
    matrix *= Matrix3D.scaleVec(object.transform.scaling);

    // matrix *= worldMatrix;

    // matrix = worldViewProjectionMatrix

    _glContext.uniformMatrix4fv(
      _programCache.getUniform(ProgramUniforms.uWorldViewMatrix),
      false,
      toFloatArray(matrix.data),
    );

    final rotation = Vec3(
      x: 0,
      y: _camera.transform.rotation.y,
      z: _camera.transform.rotation.z,
    );

    final worldMatrix = Matrix3D.rotateVec(rotation);

    _glContext.uniformMatrix4fv(
      _programCache.getUniform(ProgramUniforms.uWorld),
      false,
      toFloatArray(worldMatrix.data),
    );

    _glContext.uniform4fv(
      _programCache.getUniform(ProgramUniforms.uColor),
      toFloatArray(<double>[0.2, 1, 0.2, 1]),
    );

    final light = _light.direction.normalize();
    _glContext.uniform3fv(
      _programCache.getUniform(ProgramUniforms.uReverseLightDirection),
      toFloatArray(<double>[light.x, light.y, light.z]),
    );
  }

  void _renderDraw(SceneObject object) {
    final type = Context.TRIANGLES;
    const offset = 0;

    _glContext.drawArrays(type, offset, object.vertices.count);
  }

  void _update(double delta) {
    _light.update(delta);
    _camera.update(delta);

    for (final object in _objects) {
      object.update(delta);
    }
  }

  void _render() {
    _renderSetup();

    for (final object in _objects) {
      _renderBind(object);
      _renderDraw(object);
    }
  }
}
