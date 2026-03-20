import 'dart:convert';

import 'package:flutter_app/core/error/exceptions.dart';
import 'package:flutter_app/features/auth/data/models/user_model.dart';

/// Contract for local (on-device) auth persistence.
abstract interface class AuthLocalDataSource {
  Future<UserModel?> getCachedUser();
  Future<void> cacheUser(UserModel user);
  Future<void> clearCachedUser();
}

/// Simple key-value implementation of [AuthLocalDataSource].
///
/// In a real application, replace [_storage] with a `SharedPreferences` or
/// `FlutterSecureStorage` instance for persistent, secure storage.
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  const AuthLocalDataSourceImpl(this._storage);

  final Map<String, String> _storage;

  static const String _userKey = 'cached_user';

  @override
  Future<UserModel?> getCachedUser() async {
    try {
      final jsonStr = _storage[_userKey];
      if (jsonStr == null) return null;
      final json = jsonDecode(jsonStr) as Map<String, dynamic>;
      return UserModel.fromJson(json);
    } on FormatException catch (e) {
      throw CacheException('Failed to decode cached user: ${e.message}');
    }
  }

  @override
  Future<void> cacheUser(UserModel user) async {
    try {
      _storage[_userKey] = jsonEncode(user.toJson());
    } on JsonUnsupportedObjectError catch (e) {
      throw CacheException('Failed to encode user: $e');
    }
  }

  @override
  Future<void> clearCachedUser() async {
    _storage.remove(_userKey);
  }
}
