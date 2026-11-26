import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:network/bean/user_info_entity.dart';
import 'package:network/session_storage.dart';
import 'package:network/user.dart';

class _MemoryStorage implements SessionStorage {
  final Map<String, String> values = <String, String>{};

  @override
  String? read(String key) => values[key];

  @override
  void remove(String key) => values.remove(key);

  @override
  void write(String key, String value) => values[key] = value;
}

void main() {
  test('login persists session data without the password', () {
    final storage = _MemoryStorage();
    final user = User(storage: storage);
    final info = UserInfoEntity.fromJson(<String, dynamic>{
      'id': '8',
      'username': 'alice',
      'password': 'secret',
      'coinCount': '20',
    });
    var notifications = 0;
    var callbacks = 0;
    user.addListener(() => notifications++);
    user.on(() => callbacks++);

    user.loginSuccess(info);

    expect(user.isLoggedIn(), isTrue);
    expect(user.userName, 'alice');
    expect(user.userCoinCount, 20);
    expect(notifications, 1);
    expect(callbacks, 1);
    final stored = storage.values['userInfo']!;
    expect(stored, isNot(contains('secret')));
    expect(
      (jsonDecode(stored) as Map<String, dynamic>).containsKey('password'),
      isFalse,
    );

    final restored = User(storage: storage)..loadFromLocal();
    expect(restored.isLoggedIn(), isTrue);
    expect(restored.userName, 'alice');
    expect(restored.userCoinCount, 20);
  });

  test('logout clears persisted and in-memory session and notifies', () {
    final storage = _MemoryStorage();
    final user = User(storage: storage);
    user.loginSuccess(UserInfoEntity()..username = 'alice');
    var notifications = 0;
    var callbacks = 0;
    user.addListener(() => notifications++);
    user.on(() => callbacks++);

    user.logout();

    expect(user.isLoggedIn(), isFalse);
    expect(storage.values, isEmpty);
    expect(notifications, 1);
    expect(callbacks, 1);
  });

  test('User instances are independently injectable, not singletons', () {
    final first = User(storage: _MemoryStorage());
    final second = User(storage: _MemoryStorage());

    expect(first, isNot(same(second)));
    first.loginSuccess(UserInfoEntity()..username = 'first');
    expect(second.isLoggedIn(), isFalse);
  });
}
