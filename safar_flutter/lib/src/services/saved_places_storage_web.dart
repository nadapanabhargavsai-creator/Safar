import 'dart:js_interop';

import 'saved_places_storage.dart';

@JS('window.localStorage')
external _BrowserStorage? get _localStorage;

extension type _BrowserStorage(JSObject _) implements JSObject {
  external String? getItem(String key);
  external void setItem(String key, String value);
  external void removeItem(String key);
}

class _WebSavedPlacesStorage implements SafarSavedPlacesStorage {
  @override
  String? read(String key) {
    try {
      return _localStorage?.getItem(key);
    } catch (_) {
      return null;
    }
  }

  @override
  void write(String key, String value) {
    try {
      _localStorage?.setItem(key, value);
    } catch (_) {}
  }

  @override
  void remove(String key) {
    try {
      _localStorage?.removeItem(key);
    } catch (_) {}
  }
}

SafarSavedPlacesStorage createStorageImpl() => _WebSavedPlacesStorage();
