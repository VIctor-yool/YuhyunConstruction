# 폴더 구조 및 역할 요약

## 전체 구조

```
yuhyun_construction/
├── lib/                 # 앱 소스 코드
├── assets/              # 이미지, 아이콘 등 정적 리소스
├── android/             # Android 플랫폼 설정
├── ios/                 # iOS 플랫폼 설정
├── web/                 # 웹 플랫폼 설정
├── test/                # 테스트 코드
└── (설정 파일들)
```

---

## lib/ - 앱 소스 코드

### lib/ (루트)

| 파일 | 역할 |
|------|------|
| `main.dart` | 앱 진입점. ProviderScope로 앱을 감싸고 App 실행 |
| `app.dart` | MaterialApp 설정, 테마, 라우터 등록 |
| `app_providers.dart` | 전역 Provider 정의 (Repository 등록) |

---

### lib/core/ - 공통 기반

앱 전체에서 공유하는 설정, 유틸, 테마 등.

| 폴더/파일 | 역할 |
|-----------|------|
| **config/** | API base URL, 타임아웃 등 환경 설정 |
| `app_config.dart` | API 서버 주소, 폴링 간격 등 |
| **constants/** | 앱 전역 상수 |
| `app_constants.dart` | 라우트 경로, 저장소 키 등 |
| `app_strings.dart` | 화면 표시 문구 (한글 텍스트 통합 관리) |
| **router/** | 화면 라우팅 |
| `app_router.dart` | go_router 설정, 인증 여부에 따른 리다이렉트 |
| **theme/** | 디자인 시스템 |
| `app_theme.dart` | 라이트/다크 테마, 상태별 색상 (정상/경고/위험) |
| **utils/** | 공통 유틸 함수 |
| `status_helper.dart` | 센서 데이터 상태 판별 (정상/경고/위험) |

---

### lib/data/ - 데이터 레이어

API 통신, 모델, 저장소.

| 폴더/파일 | 역할 |
|-----------|------|
| **models/** | API 응답 → Dart 객체 변환 |
| `user.dart` | 사용자 모델 |
| `project.dart` | 프로젝트 모델 |
| `sensor.dart` | 센서(장비) 모델 |
| `sensor_data.dart` | 센서 측정 데이터 모델 |
| **repositories/** | 비즈니스 로직과 API 호출 연결 |
| `auth_repository.dart` | 로그인, 로그아웃, 토큰 저장 |
| `project_repository.dart` | 프로젝트 목록/상세 조회 |
| `sensor_repository.dart` | 센서 목록, 상세, 측정 데이터 조회 |
| **services/** | HTTP 통신 |
| `api_service.dart` | Dio 클라이언트, 토큰 인터셉터, 에러 처리 |

---

### lib/features/ - 기능별 모듈

화면별로 auth, dashboard, project, sensor로 분리.

#### features/auth/ - 인증

| 파일 | 역할 |
|------|------|
| `auth_provider.dart` | 로그인/로그아웃 상태, 토큰 초기화 |
| `presentation/login_screen.dart` | 로그인 화면 |
| `presentation/login_provider.dart` | 로그인 폼 상태 (이메일, 비밀번호) |

#### features/dashboard/ - 대시보드

| 파일 | 역할 |
|------|------|
| `dashboard_provider.dart` | 센서 목록, 최근 기록 데이터 조회 |
| `presentation/dashboard_screen.dart` | 메인 대시보드 화면 |
| `presentation/widgets/status_card.dart` | 센서 상태 카드 (정상/경고/위험 표시) |
| `presentation/widgets/recent_records_list.dart` | 최근 측정 기록 목록 |

#### features/project/ - 프로젝트

| 파일 | 역할 |
|------|------|
| `project_provider.dart` | 프로젝트 목록, 선택된 프로젝트 ID |
| `presentation/project_list_screen.dart` | 프로젝트 목록 및 선택 화면 |
| `presentation/project_select_screen.dart` | 프로젝트 선택 (리스트 화면 재사용) |

#### features/sensor/ - 센서(장비)

| 파일 | 역할 |
|------|------|
| `sensor_provider.dart` | 센서 상세, 측정 데이터 조회 |
| `presentation/sensor_detail_screen.dart` | 센서 상세 화면 |
| `presentation/widgets/sensor_chart.dart` | 측정 데이터 차트 |
| `presentation/widgets/sensor_status_badge.dart` | 상태 뱃지 (정상/경고/위험) |

---

### features 내부 공통 구조

```
feature명/
├── {feature}_provider.dart    # 해당 기능의 상태 관리
└── presentation/
    ├── {feature}_screen.dart  # 화면
    └── widgets/              # 해당 화면 전용 위젯
```

---

## assets/ - 정적 리소스

| 폴더 | 역할 |
|------|------|
| `images/` | 로고, 배경 등 이미지 |
| `icons/` | 커스텀 아이콘 |

※ 사용 시 `pubspec.yaml`의 `assets` 주석 해제 필요

---

## 플랫폼별 폴더

| 폴더 | 역할 |
|------|------|
| `android/` | Android 네이티브 코드, 앱 아이콘, 권한 등 |
| `ios/` | iOS 네이티브 코드, 앱 아이콘, 권한 등 |
| `web/` | 웹용 index.html, manifest.json |

---

## test/ - 테스트

| 폴더/파일 | 역할 |
|-----------|------|
| `widget_test.dart` | 위젯 및 앱 빌드 테스트 |

---

## 데이터 흐름 요약

```
화면 (presentation)
    ↓ watch
Provider (상태)
    ↓ 호출
Repository (저장소)
    ↓ 사용
ApiService (HTTP)
    ↓
NestJS API 서버
```
