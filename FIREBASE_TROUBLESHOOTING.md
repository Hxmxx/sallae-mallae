# Firebase 초기화 오류 해결 가이드

## 오류 메시지
```
[core/not-initialized] Firebase has not been correctly initialized.
Usually this means you've attempted to use a Firebase service before calling Firebase.initializeApp.
```

## 해결 방법

### 1. GoogleService-Info.plist 확인

**파일 위치 확인:**
```bash
ls -la ios/Runner/GoogleService-Info.plist
```

**Xcode 프로젝트에 추가되었는지 확인:**
1. Xcode에서 `ios/Runner.xcworkspace` 열기
2. 왼쪽 네비게이터에서 `Runner` 프로젝트 선택
3. `Runner` 타겟 선택
4. `Build Phases` 탭 > `Copy Bundle Resources` 확인
5. `GoogleService-Info.plist`가 목록에 있는지 확인
6. 없으면 `+` 버튼으로 추가

### 2. Bundle ID 확인

**Info.plist의 Bundle ID와 GoogleService-Info.plist의 Bundle ID가 일치하는지 확인:**

1. `ios/Runner/Info.plist`에서 `CFBundleIdentifier` 확인
2. `ios/Runner/GoogleService-Info.plist`에서 `BUNDLE_ID` 확인
3. 두 값이 정확히 일치해야 함

**현재 설정:**
- GoogleService-Info.plist: `com.example.sallaeMallae`
- Info.plist: `$(PRODUCT_BUNDLE_IDENTIFIER)`

**Xcode에서 확인:**
1. Xcode에서 프로젝트 설정 열기
2. `Runner` 타겟 선택
3. `General` 탭 > `Bundle Identifier` 확인
4. `com.example.sallaeMallae`로 설정되어 있는지 확인

### 3. Firebase Console 확인

1. [Firebase Console](https://console.firebase.google.com) 접속
2. 프로젝트 선택 (`sallae-mallae`)
3. 프로젝트 설정 > 일반 탭
4. iOS 앱이 등록되어 있는지 확인
5. Bundle ID가 일치하는지 확인

### 4. Pod 재설치

```bash
cd ios
rm -rf Pods Podfile.lock
pod install
cd ..
flutter clean
flutter pub get
```

### 5. Xcode Clean Build

1. Xcode에서 `Product` > `Clean Build Folder` (Shift + Cmd + K)
2. 또는 터미널에서:
```bash
cd ios
xcodebuild clean
cd ..
```

### 6. Flutter Clean & Rebuild

```bash
flutter clean
flutter pub get
cd ios
pod install
cd ..
flutter run
```

### 7. GoogleService-Info.plist 재다운로드

1. Firebase Console > 프로젝트 설정
2. iOS 앱 선택
3. `GoogleService-Info.plist` 다운로드
4. 기존 파일 교체:
```bash
# 백업
cp ios/Runner/GoogleService-Info.plist ios/Runner/GoogleService-Info.plist.backup

# 새 파일로 교체
# 다운로드한 파일을 ios/Runner/GoogleService-Info.plist로 복사
```

### 8. Firebase Analytics 활성화 확인

`GoogleService-Info.plist`에서:
```xml
<key>IS_ANALYTICS_ENABLED</key>
<false></false>
```

현재 Analytics가 비활성화되어 있습니다. Firebase Console에서 Analytics를 활성화한 후 `GoogleService-Info.plist`를 다시 다운로드하세요.

### 9. 디버그 모드 확인

개발 중에는 다음 명령어로 자세한 로그 확인:
```bash
flutter run --verbose
```

### 10. 시뮬레이터 vs 실제 기기

- 시뮬레이터: Firebase가 정상 작동
- 실제 기기: 네트워크 연결 및 인증서 확인 필요

## 현재 상태

✅ **완료된 작업:**
- GoogleService-Info.plist 파일 존재
- Firebase 초기화 코드에 에러 핸들링 추가
- Firebase 서비스 초기화에 에러 핸들링 추가

⚠️ **확인 필요:**
- Bundle ID 일치 여부
- Xcode 프로젝트에 GoogleService-Info.plist 포함 여부
- Firebase Analytics 활성화 여부

## 다음 단계

1. Xcode에서 Bundle ID 확인 및 수정
2. GoogleService-Info.plist가 Xcode 프로젝트에 포함되어 있는지 확인
3. Firebase Console에서 Analytics 활성화
4. 앱 재실행



