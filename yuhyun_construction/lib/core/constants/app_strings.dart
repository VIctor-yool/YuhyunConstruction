/// 화면에 표시되는 문구 (앱 전체)
class AppStrings {
  AppStrings._();

  // 앱
  static const String appName = '유현 건설 계측';
  static const String appSubtitle = '센서 계측 모니터링';

  // 인증
  static const String login = '로그인';
  static const String logout = '로그아웃';
  static const String email = '이메일';
  static const String password = '비밀번호';
  static const String emailRequired = '이메일을 입력하세요.';
  static const String passwordRequired = '비밀번호를 입력하세요.';
  static const String loginFailed = '로그인에 실패했습니다.';

  // 대시보드
  static const String sensorStatus = '센서 상태';
  static const String recentRecords = '최근 기록';
  static const String noSensors = '등록된 센서가 없습니다.';
  static const String noRecords = '최근 기록이 없습니다.';
  static const String loadError = '데이터를 불러오지 못했습니다. API 서버를 확인하세요.';
  static const String project = '프로젝트';

  // 프로젝트
  static const String noProjects = '등록된 프로젝트가 없습니다.';
  static const String projectLoadError = '프로젝트를 불러오지 못했습니다.';

  // 센서
  static const String sensorDetail = '센서 상세';
  static const String currentValue = '현재 값';
  static const String dataTrend = '데이터 추이';
  static const String sensorLoadError = '센서 정보를 불러오지 못했습니다.';
  static const String noChartData = '표시할 데이터가 없습니다.';
  static const String chartDataLoadError = '데이터를 불러오지 못했습니다.';
  static const String recordsLoadError = '기록을 불러오지 못했습니다.';
}
