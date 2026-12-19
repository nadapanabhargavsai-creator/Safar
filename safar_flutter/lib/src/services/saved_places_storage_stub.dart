import 'saved_places_storage.dart';

class _InMemorySavedPlacesStorage implements SafarSavedPlacesStorage {
  final Map<String, String> _values = {};

  @override
  String? read(String key) => _values[key];

  @override
  void write(String key, String value) => _values[key] = value;

  @override
  void remove(String key) => _values.remove(key);
}

SafarSavedPlacesStorage createStorageImpl() => _InMemorySavedPlacesStorage();
