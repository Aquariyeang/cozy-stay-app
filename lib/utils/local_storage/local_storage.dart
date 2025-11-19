import 'package:get_storage/get_storage.dart';

class MyLocalStorage {
  static final MyLocalStorage _instance = MyLocalStorage._internal();
  factory MyLocalStorage() {
    print('WLocalStorage instance created');
    return _instance;
  }
  MyLocalStorage._internal();

  final _storage = GetStorage();
  // Generic method to save models
  Future<void> saveData<T>(String key, T value) async {
    await _storage.write(key, value);
  }

  // Generic method to read models
  T? readData<T>(String key) {
    return _storage.read<T>(key);
  }

  Future<void> removeData(String key) async {
    await _storage.remove(key);
  }

  // Clear all models in storage
  Future<void> clearAll() async {
    await _storage.erase();
  }
}
