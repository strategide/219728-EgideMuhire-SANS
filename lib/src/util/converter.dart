import 'dart:js_interop';
import 'dart:typed_data' as data;

JSFloat32Array toFloatArray(List<double> values) {
  return data.Float32List.fromList(values).toJS;
}

JSUint8Array toIntArray(List<int> values) {
  return data.Uint8List.fromList(values).toJS;
}
