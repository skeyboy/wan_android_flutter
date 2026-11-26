import 'package:mmkv/mmkv.dart';

/// Synchronous key/value persistence used by the current user session.
abstract interface class SessionStorage {
  String? read(String key);

  void write(String key, String value);

  void remove(String key);
}

/// MMKV-backed implementation of [SessionStorage].
class MmkvSessionStorage implements SessionStorage {
  MMKV? _mmkv;

  MMKV get _storage => _mmkv ??= MMKV.defaultMMKV();

  @override
  String? read(String key) => _storage.decodeString(key);

  @override
  void write(String key, String value) => _storage.encodeString(key, value);

  @override
  void remove(String key) => _storage.removeValue(key);
}
