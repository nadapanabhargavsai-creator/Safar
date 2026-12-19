import 'saved_places_storage_stub.dart'
    if (dart.library.js_interop) 'saved_places_storage_web.dart'
    as impl;

/// Minimal key/value persistence for saved Home / College / Work places.
abstract class SafarSavedPlacesStorage {
  String? read(String key);
  void write(String key, String value);
  void remove(String key);
}

SafarSavedPlacesStorage createSafarSavedPlacesStorage() =>
    impl.createStorageImpl();
