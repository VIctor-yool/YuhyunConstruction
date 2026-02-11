/// API 및 앱 설정
///
/// [배포 시 API URL 변경]
/// flutter run --dart-define=API_BASE_URL=https://api.회사도메인.com
/// flutter build apk --dart-define=API_BASE_URL=https://api.회사도메인.com
class AppConfig {
  AppConfig._();

  /// NestJS API 서버 주소
  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'http://localhost:3000',
  );

  /// API 타임아웃 (초)
  static const int apiTimeoutSeconds = 30;

  /// 데이터 폴링 간격 (초)
  static const int pollIntervalSeconds = 5;
}
