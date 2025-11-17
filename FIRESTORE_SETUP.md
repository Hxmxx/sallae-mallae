# Firestore 설정 가이드

## 파일 구조

```
프로젝트 루트/
├── firestore.rules          # 보안 규칙
├── firestore.indexes.json   # 인덱스 설정
└── lib/
    ├── data/datasources/remote/firebase/
    │   └── firestore_datasource.dart  # Firestore 데이터소스
    └── services/firestore/
        └── firestore_service.dart      # Firestore 서비스
```

## 보안 규칙 배포

### Firebase CLI 사용

1. Firebase CLI 설치 (미설치 시)
```bash
npm install -g firebase-tools
```

2. Firebase 로그인
```bash
firebase login
```

3. 프로젝트 초기화 (최초 1회)
```bash
firebase init firestore
```

4. 보안 규칙 배포
```bash
firebase deploy --only firestore:rules
```

5. 인덱스 배포
```bash
firebase deploy --only firestore:indexes
```

### Firebase Console 사용

1. [Firebase Console](https://console.firebase.google.com) 접속
2. 프로젝트 선택
3. Firestore Database > Rules 탭
4. `firestore.rules` 파일 내용 복사하여 붙여넣기
5. "게시" 버튼 클릭

## 데이터 구조

### 사용자 프로필
```
users/{userId}
├── email: string
├── createdAt: timestamp
└── updatedAt: timestamp
```

### 즐겨찾기
```
favorites/{userId}/items/{apartmentId}
├── apartmentId: string
├── apartmentName: string
└── createdAt: timestamp
```

### 가점 계산 기록
```
scores/{userId}/history/{scoreId}
├── apartmentId: string
├── score: number
└── calculatedAt: timestamp
```

### FCM 토큰
```
fcm_tokens/{userId}
├── token: string
└── updatedAt: timestamp
```

## 보안 규칙 설명

### 주요 규칙

1. **인증 필수**: 모든 데이터 접근은 인증된 사용자만 가능
2. **소유권 검증**: 사용자는 본인의 데이터만 접근 가능
3. **읽기 전용 공개 데이터**: `public/` 경로는 인증된 사용자 모두 읽기 가능
4. **불변 데이터**: 가점 계산 기록은 생성 후 수정 불가

### 테스트 모드 (개발용)

개발 중에는 다음 규칙으로 시작할 수 있습니다:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.time < timestamp.date(2025, 12, 31);
    }
  }
}
```

⚠️ **주의**: 프로덕션 환경에서는 절대 사용하지 마세요!

## 사용 예제

### 사용자 프로필 저장
```dart
await FirestoreService.saveUserProfile(
  userId: 'user123',
  email: 'user@example.com',
);
```

### 즐겨찾기 추가
```dart
await FirestoreService.addFavorite(
  userId: 'user123',
  apartmentId: 'apt001',
  apartmentName: '행복주택 A단지',
);
```

### 실시간 즐겨찾기 구독
```dart
FirestoreService.streamFavorites('user123').listen((snapshot) {
  // 즐겨찾기 목록 업데이트 처리
});
```

## 인덱스 설정

복합 쿼리를 사용하는 경우 Firebase Console에서 인덱스가 자동 생성되거나, 
`firestore.indexes.json` 파일을 배포하여 미리 생성할 수 있습니다.

## 문제 해결

### 권한 오류
- Firebase Authentication이 활성화되어 있는지 확인
- 보안 규칙이 올바르게 배포되었는지 확인
- 사용자가 로그인되어 있는지 확인

### 쿼리 오류
- 필요한 인덱스가 생성되었는지 확인
- 쿼리 조건이 인덱스와 일치하는지 확인

