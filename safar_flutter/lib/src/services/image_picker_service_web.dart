import 'dart:async';
import 'dart:js_interop';
import 'dart:js_interop_unsafe';

@JS('document')
external JSObject get _document;

@JS('FileReader')
external JSFunction get _fileReaderCtor;

@JS('Image')
external JSFunction get _imageCtor;

Future<String?> pickProfileImageDataUrlImpl() {
  final completer = Completer<String?>();
  final input = _document.callMethod<JSObject>(
    'createElement'.toJS,
    'input'.toJS,
  );
  input['type'] = 'file'.toJS;
  input['accept'] = 'image/*'.toJS;

  var settled = false;
  void complete(String? value) {
    if (!settled) {
      settled = true;
      completer.complete(value);
    }
  }

  final onChange = ((JSObject _) {
    final files = input['files'] as JSObject?;
    final length = (files?['length'] as JSNumber?)?.toDartInt ?? 0;
    if (files == null || length == 0) {
      complete(null);
      return;
    }
    final file = files.callMethod<JSObject>('item'.toJS, 0.toJS);
    final reader = _fileReaderCtor.callAsConstructor<JSObject>();

    final onLoadEnd = ((JSObject _) {
      final rawUrl = (reader['result'] as JSString?)?.toDart;
      if (rawUrl == null || rawUrl.isEmpty) {
        complete(null);
        return;
      }

      final img = _imageCtor.callAsConstructor<JSObject>();
      final onImgLoad = ((JSObject _) {
        try {
          const size = 256;
          final w = (img['naturalWidth'] as JSNumber?)?.toDartDouble ?? 0;
          final h = (img['naturalHeight'] as JSNumber?)?.toDartDouble ?? 0;
          if (w <= 0 || h <= 0) {
            complete(null);
            return;
          }
          final canvas = _document.callMethod<JSObject>(
            'createElement'.toJS,
            'canvas'.toJS,
          );
          canvas['width'] = size.toJS;
          canvas['height'] = size.toJS;
          final ctx = canvas.callMethod<JSObject>('getContext'.toJS, '2d'.toJS);

          // Center-crop to a clean square avatar.
          final side = w < h ? w : h;
          final sx = (w - side) / 2.0;
          final sy = (h - side) / 2.0;
          ctx.callMethodVarArgs<JSAny?>(
            'drawImage'.toJS,
            [
              img,
              sx.toJS,
              sy.toJS,
              side.toJS,
              side.toJS,
              0.toJS,
              0.toJS,
              size.toJS,
              size.toJS,
            ],
          );

          final jpegUrl = canvas.callMethod<JSString>(
            'toDataURL'.toJS,
            'image/jpeg'.toJS,
            0.82.toJS,
          );
          complete(jpegUrl.toDart);
        } catch (_) {
          complete(null);
        }
      }).toJS;
      final onImgErr = ((JSObject _) => complete(null)).toJS;

      img['onload'] = onImgLoad;
      img['onerror'] = onImgErr;
      img['src'] = rawUrl.toJS;
    }).toJS;

    final onReaderErr = ((JSObject _) => complete(null)).toJS;
    reader['onloadend'] = onLoadEnd;
    reader['onerror'] = onReaderErr;
    reader.callMethod<JSAny?>('readAsDataURL'.toJS, file);
  }).toJS;

  final onCancel = ((JSObject _) => complete(null)).toJS;
  input['onchange'] = onChange;
  input['oncancel'] = onCancel;
  input.callMethod<JSAny?>('click'.toJS);

  return completer.future;
}
