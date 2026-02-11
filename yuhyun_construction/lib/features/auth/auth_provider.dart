import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:yuhyun_construction/core/constants/app_constants.dart';
import 'package:yuhyun_construction/data/models/user.dart';
import 'package:yuhyun_construction/data/repositories/auth_repository.dart';
import 'package:yuhyun_construction/data/services/api_service.dart';

final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) async {
  return SharedPreferences.getInstance();
});

final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService(token: null);
});

final authStateProvider = StateNotifierProvider<AuthNotifier, AsyncValue<User?>>((ref) {
  return AuthNotifier(ref);
});

class AuthNotifier extends StateNotifier<AsyncValue<User?>> {
  AuthNotifier(this._ref) : super(const AsyncValue.loading()) {
    Future.microtask(() => _init());
  }

  final Ref _ref;

  Future<void> _init() async {
    try {
      final prefs = await _ref.read(sharedPreferencesProvider.future);
      final token = prefs.getString(AppConstants.tokenKey);
      final userId = prefs.getString(AppConstants.userIdKey);

      if (token == null || token.isEmpty) {
        state = const AsyncValue.data(null);
        return;
      }

      final api = _ref.read(apiServiceProvider);
      api.updateToken(token);

      state = AsyncValue.data(
        User(id: userId ?? '', email: 'user@example.com', name: 'User'),
      );
    } catch (_) {
      state = const AsyncValue.data(null);
    }
  }

  Future<void> login(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final prefs = await _ref.read(sharedPreferencesProvider.future);
      final api = _ref.read(apiServiceProvider);
      final repo = AuthRepository(apiService: api, prefs: prefs);
      final user = await repo.login(email, password);
      state = AsyncValue.data(user);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> logout() async {
    try {
      final prefs = await _ref.read(sharedPreferencesProvider.future);
      final api = _ref.read(apiServiceProvider);
      final repo = AuthRepository(apiService: api, prefs: prefs);
      await repo.logout();
    } catch (_) {}
    state = const AsyncValue.data(null);
  }
}
