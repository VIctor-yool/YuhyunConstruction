/// 앱 전역 상수 (키, 라우트 등)
class AppConstants {
  AppConstants._();

  static const String appName = '유현 건설 계측';

  // 저장소 키
  static const String tokenKey = 'auth_token';
  static const String userIdKey = 'user_id';

  // 라우트
  static const String loginRoute = '/login';
  static const String dashboardRoute = '/';
  static const String projectsRoute = '/projects';
  static const String sensorRoute = '/sensors';
}
