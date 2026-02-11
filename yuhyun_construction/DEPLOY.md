# 유현 건설 계측 - 배포 가이드

## 1. API 서버 주소 설정

배포 시 NestJS API 서버 주소를 지정합니다.

```bash
# 개발 (로컬)
flutter run

# 운영 서버 배포
flutter run --dart-define=API_BASE_URL=https://api.회사도메인.com

# APK 빌드
flutter build apk --dart-define=API_BASE_URL=https://api.회사도메인.com

# iOS 빌드
flutter build ios --dart-define=API_BASE_URL=https://api.회사도메인.com

# 웹 빌드
flutter build web --dart-define=API_BASE_URL=https://api.회사도메인.com
```

## 2. 앱 이름 변경

- **Android**: `android/app/src/main/res/values/strings.xml` - `app_name`
- **iOS**: `ios/Runner/Info.plist` - `CFBundleDisplayName`, `CFBundleName`
- **웹**: `web/index.html` - `title`, `manifest.json` - `name`, `short_name`
- **문구 통합**: `lib/core/constants/app_strings.dart`

## 3. 폴더 구조

```
lib/
├── core/           # 공통 설정, 테마, 라우터, 유틸
├── data/           # API, 모델, 저장소
├── features/       # 기능별 (auth, dashboard, project, sensor)
assets/
├── images/         # 이미지
└── icons/          # 아이콘
```

## 4. 실행

```bash
flutter pub get
flutter run
```

## 5. 필수 환경

- Flutter SDK ^3.10.7
- NestJS API 서버 (인증, 센서, 프로젝트 API)
