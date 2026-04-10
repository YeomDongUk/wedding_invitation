# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Commands (HTML version — site/)

```bash
# 로컬 개발 (assets 심링크 필요)
ln -s ../assets site/assets   # 최초 1회
cd site && python3 -m http.server 8080

# dev 배포 (guest-book.js에서 TABLE='messages_dev')
firebase hosting:channel:deploy dev

# prod 배포 (guest-book.js에서 TABLE='messages'로 변경 후)
firebase deploy --only hosting
```

## Commands (Flutter version — legacy)

```bash
# 개발 실행
fvm flutter run -d chrome \
  --dart-define=SUPABASE_URL=https://lnrhqjevrinwhscezgap.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=sb_publishable_d8e6QEHycHVEWWAk0BpudA_Z6g-tNYZ

# 프로덕션 빌드 (messages 테이블 사용)
fvm flutter build web --release \
  --dart-define=SUPABASE_URL=https://lnrhqjevrinwhscezgap.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=sb_publishable_d8e6QEHycHVEWWAk0BpudA_Z6g-tNYZ \
  --dart-define=MESSAGES_TABLE=messages

# dev 배포 (messages_dev 테이블 / Firebase 프리뷰 채널 → 별도 URL로 컨펌용)
fvm flutter build web --release \
  --dart-define=SUPABASE_URL=https://lnrhqjevrinwhscezgap.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=sb_publishable_d8e6QEHycHVEWWAk0BpudA_Z6g-tNYZ && \
cp -r build/web/. public/ && \
firebase hosting:channel:deploy dev

# prod 배포 (messages 테이블 / Firebase live 채널)
fvm flutter build web --release \
  --dart-define=SUPABASE_URL=https://lnrhqjevrinwhscezgap.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=sb_publishable_d8e6QEHycHVEWWAk0BpudA_Z6g-tNYZ \
  --dart-define=MESSAGES_TABLE=messages && \
cp -r build/web/. public/ && \
firebase deploy --only hosting

# 정적 분석
fvm flutter analyze

# 코드젠 (router.g.dart, assets.gen.dart 재생성)
fvm dart run build_runner build --delete-conflicting-outputs
```

## 아키텍처

**Flutter Web** 청첩장 앱. 최대 너비 1125px 기준 디자인.

### 라우팅

`go_router` + `go_router_builder` 코드젠. 라우트 정의는 `lib/router/router.dart`, 생성 파일은 `router.g.dart`.

| 경로 | 뷰 |
|------|----|
| `/` | WeddingInfoView (메인) |
| `/guest-book` | GuestBookView (축하의 한마디) |
| `/bread-map` | BreadMapView |
| `/bus-info` | BusInfoView |

### 디자인 시스템

- **반응형**: `context.scale` (`lib/common/app_scale.dart`) — 모든 `fontSize`, `padding`에 곱해서 사용. 기준 너비 1125px.
- **스크롤**: `AppScrollView` 로 화면 래핑. 내부에서 `ConstrainedBox(maxWidth: 1125)` 처리.
- **색상**: `AppColors` (`lib/common/app_colors.dart`)
- **폰트**: `AppFonts.nanum` / `AppFonts.zen` / `AppFonts.buJangNim` / `AppFonts.gangInHan` (`lib/common/app_fonts.dart`)
- **섹션 헤더**: `StrokeText` 위젯 사용 (`lib/common/stroke_text.dart`)
- **간격**: `AspectRatio(aspectRatio: 1125 / N)` 패턴으로 수직 여백 표현
- **에셋**: `flutter_gen`으로 생성된 `Assets.image.*` 사용 (`lib/assets/assets.gen.dart`)

### GuestBook 레이어 구조

UseCase → Repository 패턴으로 분리. View는 UseCase만 호출.

```
lib/feature/guest_book/
├── model/message_model.dart
├── session_util.dart              # localStorage session_id (web 패키지)
├── repository/
│   ├── message_repository.dart        # abstract
│   └── message_repository_impl.dart   # Supabase 구현체
└── usecase/
    ├── fetch_messages_usecase.dart
    ├── submit_message_usecase.dart
    ├── subscribe_messages_usecase.dart
    └── dispose_guest_book_usecase.dart
```

View에서 의존성 직접 생성 (별도 DI 없음):
```dart
final _repo = MessageRepositoryImpl();
late final _fetch = FetchMessagesUseCase(_repo);
```

### Supabase 환경 분리

테이블 2개로 dev/prod 분리. `--dart-define=MESSAGES_TABLE` 미지정 시 `messages_dev` 사용.

| 테이블 | 용도 |
|--------|------|
| `messages_dev` | 개발/테스트 (기본값) |
| `messages` | 실제 하객용 |

### 린트

`very_good_analysis` 기반. 주요 규칙:
- `always_use_package_imports`: 상대경로 import 금지, `package:` 사용
- `strict-casts: true`
- `*.g.dart`, `*.gr.dart` 린트 제외
