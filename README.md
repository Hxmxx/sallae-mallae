# 살래말래 (LH 청약 도우미)

LH 청약 절차를 간소화하고 청약 준비를 효율화하는 모바일 애플리케이션입니다.

## 주요 기능

- 📅 청약 일정 캘린더
- 🧮 청약 가점 자동 계산
- 🏢 분양 단지 검색 및 비교
- ⭐ 관심 단지 즐겨찾기

## 환경 설정

### 1. 패키지 설치
```bash
flutter pub get
```

### 2. API 키 설정
`.env` 파일에 공공데이터 포털 API 키를 입력하세요:
```
PUBLIC_DATA_API_KEY=여기에_키_입력
```

### 3. Firebase 설정 (선택)
1. Firebase Console에서 iOS 앱 등록
2. `GoogleService-Info.plist` 다운로드
3. `ios/Runner/` 폴더에 복사

### 4. 코드 생성
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

## 실행

```bash
flutter run
```

## 테스트

```bash
# 단위 테스트
flutter test

# 위젯 테스트
flutter test test/widget

# 통합 테스트
flutter test test/integration
```

## 프로젝트 구조

```
lib/
├── core/          # 공통 기능
├── data/          # 데이터 계층
├── domain/        # 비즈니스 로직
├── presentation/  # UI 계층
└── services/      # 서비스
```

## 기술 스택

- **Framework**: Flutter
- **상태관리**: Riverpod
- **로컬 DB**: Drift (SQLite)
- **네트워크**: Dio + Retrofit
- **백엔드**: Firebase (Firestore, FCM, Analytics)

## 개발 정보

- **개발 기간**: 2025.11.03 ~ 2025.12.01
- **플랫폼**: iOS
- **GitHub**: https://github.com/Hxmxx/sallae-mallae.git
- **Notion**: https://haminni-dev.notion.site/2a029e611a0f8040a52cebb4273ca5ea
