import 'package:shared_preferences/shared_preferences.dart';
import 'package:yuhyun_construction/core/constants/app_constants.dart';
import 'package:yuhyun_construction/data/models/user.dart';
import 'package:yuhyun_construction/data/services/api_service.dart';

/// 인증 관련 저장소
class AuthRepository {
  AuthRepository({
    required ApiService apiService,
    required SharedPreferences prefs,
  })  : _api = apiService,
        _prefs = prefs;

  final ApiService _api;
  final SharedPreferences _prefs;

  Future<String?> getStoredToken() async {
    return _prefs.getString(AppConstants.tokenKey);
  }

  Future<void> saveToken(String token) async {
    await _prefs.setString(AppConstants.tokenKey, token);
    _api.updateToken(token);
  }

  Future<void> saveUserId(String userId) async {
    await _prefs.setString(AppConstants.userIdKey, userId);
  }

  Future<String?> getStoredUserId() async {
    return _prefs.getString(AppConstants.userIdKey);
  }

  Future<void> clearAuth() async {
    await _prefs.remove(AppConstants.tokenKey);
    await _prefs.remove(AppConstants.userIdKey);
    _api.updateToken(null);
  }

  /// 로그인 (NestJS API 연동 시 구현)
  Future<User> login(String email, String password) async {
    final response = await _api.dio.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );

    final data = response.data as Map<String, dynamic>;
    final token = data['access_token'] as String? ?? data['token'] as String?;
    final userData = data['user'] as Map<String, dynamic>? ?? data;

    if (token == null || token.isEmpty) {
      throw Exception('토큰을 받지 못했습니다.');
    }

    final user = User.fromJson(userData);
    await saveToken(token);
    await saveUserId(user.id);

    return user;
  }

  Future<void> logout() async {
    await clearAuth();
  }
}
