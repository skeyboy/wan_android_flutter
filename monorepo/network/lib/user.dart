import 'dart:convert';

import 'package:base/utils/log_util.dart';
import 'package:flutter/foundation.dart';
import 'package:network/bean/user_info_entity.dart';
import 'package:network/session_storage.dart';

typedef LoginStatusChangeCallback = void Function();

/// Holds the current user and persists the session through [SessionStorage].
class User extends ChangeNotifier {
  static const String _userInfoKey = 'userInfo';

  final SessionStorage _storage;
  UserInfoEntity? _userInfoEntity;

  final List<LoginStatusChangeCallback> _list = [];

  User({SessionStorage? storage}) : _storage = storage ?? MmkvSessionStorage();

  bool isLoggedIn() => _userInfoEntity != null;

  String get userName => _userInfoEntity!.username;

  int get userCoinCount => _userInfoEntity!.coinCount;

  void on(LoginStatusChangeCallback loginStatusChange) {
    _list.add(loginStatusChange);
  }

  void off(LoginStatusChangeCallback loginStatusChange) {
    _list.remove(loginStatusChange);
  }

  void loadFromLocal() {
    try {
      final content = _storage.read(_userInfoKey);
      if (content == null || content.isEmpty) return;
      final json = jsonDecode(content);
      if (json is! Map<String, dynamic>) return;
      _userInfoEntity = UserInfoEntity.fromJson(json);
    } on Object catch (error) {
      WanLog.e('load user info from local error- $error');
    }
  }

  void loginSuccess(UserInfoEntity userInfoEntity) {
    _userInfoEntity = userInfoEntity;
    try {
      final json = userInfoEntity.toJson()..remove('password');
      _storage.write(_userInfoKey, jsonEncode(json));
    } on Object catch (error) {
      WanLog.e('save user info to local error- $error');
    }
    notifyListeners();
    for (final callback in List<LoginStatusChangeCallback>.of(_list)) {
      callback();
    }
  }

  void logout() {
    _userInfoEntity = null;
    try {
      _storage.remove(_userInfoKey);
    } on Object catch (error) {
      WanLog.e('logout user info error- $error');
    }
    notifyListeners();
    for (final callback in List<LoginStatusChangeCallback>.of(_list)) {
      callback();
    }
  }
}
