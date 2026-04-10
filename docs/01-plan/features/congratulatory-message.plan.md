# Plan: 청첩장 축하의 한마디 기능

## Executive Summary

| 항목 | 내용 |
|------|------|
| Feature | 청첩장 축하의 한마디 (Supabase) |
| 시작일 | 2026-04-10 |
| 목표일 | TBD |

### Value Delivered

| 관점 | 내용 |
|------|------|
| **Problem** | 결혼식 청첩장을 받은 하객이 축하 메시지를 전달할 수단이 없어 일방적 정보 전달에 그침 |
| **Solution** | Supabase를 백엔드로 사용해 하객이 실시간으로 축하 메시지를 남기고 신랑·신부가 확인할 수 있는 기능 구현 |
| **Function UX Effect** | 메시지 작성(내용·이미지 선택 첨부) → 실시간 목록 조회 → 내가 쓴 메시지 구분 표시 → 신랑·신부 관리자 확인 |
| **Core Value** | 하객과 신랑·신부 간의 감성적 연결을 만들어 청첩장을 단순 초대장에서 소통 공간으로 격상 |

---

## 1. 기능 개요

### 1.1 목적

온라인 청첩장에서 하객이 **축하의 한마디**를 남길 수 있도록 하고, 신랑·신부(관리자)가 이를 확인·관리할 수 있는 기능을 Supabase 기반으로 구현한다.

### 1.2 현재 프로젝트 상태

- **프레임워크**: Flutter Web (Dart)
- **기존 라우트**: `/guest-book` → `GuestBookView` 이미 존재 (스켈레톤 상태)
- **기존 패키지**: `go_router`, `url_launcher`, `web` (localStorage 접근 가능)
- **추가 필요 패키지**: `supabase_flutter`, `uuid`, `file_picker`

### 1.3 범위 (In-scope)

- 하객이 축하 메시지를 작성·제출하는 폼 (이름 없음)
- 브라우저 localStorage에 익명 session_id 발급·보존 (`web` 패키지 활용)
- 메시지당 이미지 1장 선택 첨부 (Supabase Storage)
- 작성된 메시지 목록 전체 공개 조회 (최신순)
- Supabase DB 저장 및 실시간 구독(Realtime)
- 관리자(신랑·신부) 메시지 전체 조회 및 삭제

### 1.4 범위 외 (Out-of-scope)

- 공개/비공개 구분 없음 (모든 메시지 공개)
- 이름 수집 없음 (익명)
- 회원가입/로그인 시스템 (하객은 비회원으로 작성)
- 메시지 수정 기능
- 이미지 복수 첨부
- 좋아요·댓글 등 소셜 기능

---

## 2. 요구사항

### 2.1 기능 요구사항

| ID | 요구사항 | 우선순위 |
|----|----------|----------|
| FR-01 | 최초 방문 시 브라우저 localStorage에 UUID `session_id`를 발급하고 보존한다 | Must |
| FR-02 | 하객은 메시지(필수), 이미지(선택)를 입력하고 제출할 수 있다 (이름 없음) | Must |
| FR-03 | 제출 시 `session_id`와 함께 Supabase `messages` 테이블에 저장된다 | Must |
| FR-04 | 이미지 첨부 시 Supabase Storage에 업로드하고 URL을 `messages`에 저장한다 | Must |
| FR-05 | 메시지당 이미지는 최대 1장, 허용 형식은 jpg/png/webp, 최대 5MB | Must |
| FR-06 | 모든 메시지는 공개이며 최신순으로 목록에 노출된다 | Must |
| FR-07 | 목록에서 현재 기기의 `session_id`와 일치하는 메시지는 "내 메시지"로 구분 표시된다 | Must |
| FR-08 | Supabase Realtime으로 새 메시지가 즉시 목록에 반영된다 | Should |
| FR-09 | 관리자(신랑·신부)는 Supabase Dashboard 또는 별도 관리 API로 메시지를 조회·삭제할 수 있다 | Should |
| FR-10 | 스팸 방지를 위해 동일 session_id에서 연속 제출을 클라이언트에서 제한한다 | Could |

### 2.2 비기능 요구사항

| 항목 | 기준 |
|------|------|
| 성능 | 메시지 목록 로딩 < 1초 |
| 보안 | RLS(Row Level Security) 정책으로 메시지 접근 제어 |
| 확장성 | 최대 1,000건 메시지 처리 가능 |
| 가용성 | Supabase 무료 플랜 기준 운영 |

---

## 3. 기술 스택

| 레이어 | 기술 | 이유 |
|--------|------|------|
| Backend/DB | **Supabase** (PostgreSQL) | 설정 최소화, RLS 내장, Realtime 지원 |
| Flutter 클라이언트 | `supabase_flutter` | Flutter 공식 Supabase SDK, Realtime 지원 |
| 파일 저장 | Supabase Storage | 이미지 업로드·CDN 제공 |
| Realtime | Supabase Realtime (Postgres Changes) | 새 메시지 즉시 반영 |
| 보안 | Supabase RLS + anon key | 메시지·스토리지 접근 제어 |
| localStorage | `web` 패키지 (`window.localStorage`) | 이미 pubspec에 포함, session_id 저장 |
| UUID 생성 | `uuid` 패키지 | Dart에서 `crypto.randomUUID()` 대체 |
| 이미지 선택 | `file_picker` 패키지 | Flutter Web에서 파일 선택 |
| 환경변수 | `--dart-define` (빌드/런타임 주입) | Flutter Web 환경변수 방식 |
| 프론트엔드 | **기존 Flutter Web 청첩장**에 통합 | `GuestBookView` (`/guest-book`) 확장 |

---

## 4. pubspec.yaml 변경 사항

```yaml
dependencies:
  # 기존
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  go_router: ^17.0.0
  url_launcher: ^6.3.2
  flutter_naver_map_web:
    path: '../flutter_naver_map_web'
  web: ^1.1.1

  # 추가 필요
  supabase_flutter: ^2.0.0
  uuid: ^4.0.0
  file_picker: ^8.0.0
```

---

## 5. 데이터 모델

### 5.1 `messages` 테이블

```sql
create table messages (
  id          uuid primary key default gen_random_uuid(),
  session_id  text not null,  -- 클라이언트 localStorage UUID (작성자 식별용)
  content     text not null,
  image_url   text,           -- Supabase Storage public URL (nullable)
  created_at  timestamptz not null default now()
);
```

> `session_id`는 서버가 발급하지 않고 Flutter Web에서 `uuid` 패키지로 생성 후 `window.localStorage`에 저장한다. 로그인 없이 "내가 쓴 메시지"를 구분하는 용도로만 사용하며 보안 식별자가 아니다.

### 5.2 Supabase Storage 버킷

```
버킷명: message-images
접근: public (이미지 URL로 직접 접근 가능)
허용 MIME: image/jpeg, image/png, image/webp
파일 크기 제한: 5MB
경로 규칙: {message_id}/{filename}
```

### 5.3 RLS 정책

```sql
-- 모든 메시지 누구나 조회 가능
create policy "messages readable by all"
  on messages for select
  using (true);

-- 삽입은 누구나 가능 (anon key)
create policy "anyone can insert"
  on messages for insert
  with check (true);

-- 삭제는 service_role만 가능 (관리자)
create policy "admin can delete"
  on messages for delete
  using (auth.role() = 'service_role');
```

---

## 6. API 설계 (Flutter/Dart)

`supabase_flutter` SDK를 직접 사용 (별도 서버/Edge Functions 불필요).

### 6.1 초기화 (main.dart)

```dart
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: const String.fromEnvironment('SUPABASE_URL'),
    anonKey: const String.fromEnvironment('SUPABASE_ANON_KEY'),
  );
  runApp(const MyApp());
}

final supabase = Supabase.instance.client;
```

### 6.2 session_id 발급 (Flutter Web, `web` 패키지)

```dart
import 'package:uuid/uuid.dart';
import 'package:web/web.dart' as web;

String getSessionId() {
  final storage = web.window.localStorage;
  var id = storage.getItem('session_id');
  if (id == null || id.isEmpty) {
    id = const Uuid().v4();
    storage.setItem('session_id', id);
  }
  return id;
}
```

### 6.3 이미지 선택 + 업로드 → 메시지 저장

```dart
import 'package:file_picker/file_picker.dart';

Future<void> submitMessage(String content) async {
  final sessionId = getSessionId();
  String? imageUrl;

  if (selectedFile != null) {
    final fileName = '${const Uuid().v4()}.${ext}';
    await supabase.storage
        .from('message-images')
        .uploadBinary(fileName, selectedFile!.bytes!,
            fileOptions: FileOptions(contentType: selectedFile!.extension));
    imageUrl = supabase.storage
        .from('message-images')
        .getPublicUrl(fileName);
  }

  await supabase.from('messages').insert({
    'session_id': sessionId,
    'content': content,
    'image_url': imageUrl,
  });
}
```

### 6.4 메시지 목록 조회

```dart
Future<List<Map<String, dynamic>>> fetchMessages() async {
  final data = await supabase
      .from('messages')
      .select('id, session_id, content, image_url, created_at')
      .order('created_at', ascending: false);
  return List<Map<String, dynamic>>.from(data);
}

// 내 메시지 구분
bool isMine(Map<String, dynamic> msg) =>
    msg['session_id'] == getSessionId();
```

### 6.5 Realtime 구독

```dart
supabase
    .channel('messages')
    .onPostgresChanges(
      event: PostgresChangeEvent.insert,
      schema: 'public',
      table: 'messages',
      callback: (payload) => handleNewMessage(payload.newRecord),
    )
    .subscribe();
```

---

## 7. 파일 구조 (Flutter 프로젝트 기준)

```
lib/
├── main.dart                          # Supabase.initialize() 추가
├── feature/
│   └── guest_book/
│       ├── guest_book_view.dart       # 기존 스켈레톤 → 실제 UI 구현
│       ├── guest_book_controller.dart # 메시지 CRUD + Realtime 로직
│       └── widget/
│           ├── message_input_form.dart    # 메시지 작성 폼
│           ├── message_list.dart          # 메시지 목록
│           └── message_card.dart          # 개별 메시지 카드 (내 메시지 구분)
└── common/
    └── supabase_client.dart           # supabase 인스턴스 export
```

---

## 8. 환경 변수 및 환경 분리

Flutter Web은 `--dart-define`으로 환경변수를 주입한다.

Supabase 프로젝트는 1개. 같은 프로젝트 안에서 테이블 2개로 dev/prod 분리.

| 테이블 | 용도 |
|--------|------|
| `messages_dev` | 개발/테스트 (기본값) |
| `messages` | 실제 하객용 (청첩장 배포 후) |

```bash
# 개발 실행 (기본값 messages_dev)
flutter run -d chrome \
  --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJxxx...

# 실제 배포 빌드
flutter build web \
  --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJxxx... \
  --dart-define=MESSAGES_TABLE=messages
```

> `service_role` key는 클라이언트에 절대 포함 금지.

---

## 9. 구현 순서

```
1. pubspec.yaml에 supabase_flutter, uuid, file_picker 추가
   ↓
2. Supabase 프로젝트 생성 (Dashboard)
   ↓
3. messages 테이블 생성 + RLS 정책 적용 (SQL Editor)
   ↓
4. Storage 버킷 생성 (message-images, public) + 업로드 정책
   ↓
5. main.dart에 Supabase.initialize() 추가
   ↓
6. supabase_client.dart 생성 (supabase 인스턴스 export)
   ↓
7. getSessionId() 유틸 구현 (web 패키지 localStorage)
   ↓
8. guest_book_controller.dart 구현 (CRUD + Realtime)
   ↓
9. message_input_form.dart 구현 (텍스트 + 이미지 선택)
   ↓
10. message_card.dart 구현 (내 메시지 구분 표시)
    ↓
11. message_list.dart 구현 (목록 + Realtime 갱신)
    ↓
12. GuestBookView 완성 (기존 스켈레톤 교체)
    ↓
13. Realtime 구독 연동 확인
    ↓
14. 관리자용 삭제 기능 (선택)
```

---

## 10. 리스크 및 대응

| 리스크 | 가능성 | 대응 |
|--------|--------|------|
| 비속어/도배 메시지 | 중 | 클라이언트 Rate Limit + 관리자 삭제 기능 |
| 부적절한 이미지 업로드 | 중 | 관리자 삭제 기능, MIME 타입 제한 (file_picker 필터) |
| Supabase Storage 용량 (무료 1GB) | 낮음 | 5MB 제한 × 1,000건 기준, 실제 평균 훨씬 작음 |
| Supabase 무료 플랜 DB 제한 (500MB, 50K rows) | 낮음 | 메시지 1,000건 이내로 충분 |
| Realtime 연결 불안정 | 낮음 | fetchMessages() polling fallback 추가 가능 |
| Flutter Web의 file_picker 웹 호환성 | 낮음 | `file_picker` v8+ Web 지원 안정화됨 |
| `--dart-define` 환경변수 노출 (번들에 포함) | 중 | anon key는 공개 설계이므로 허용, service_role key는 절대 클라이언트에 포함 금지 |

---

## 11. 완료 기준 (Definition of Done)

- [ ] `messages` 테이블 및 RLS 정책 생성 완료
- [ ] `message-images` Storage 버킷 생성 및 업로드 정책 설정
- [ ] 최초 방문 시 localStorage에 `session_id` 발급
- [ ] 하객이 메시지를 제출할 수 있다 (이름 없음)
- [ ] 이미지 첨부 시 Storage에 업로드되고 URL이 메시지에 저장된다
- [ ] 메시지 목록에 이미지가 표시된다
- [ ] 내 session_id와 일치하는 메시지가 구분 표시된다
- [ ] 새 메시지 제출 시 Realtime으로 목록이 자동 갱신된다
- [ ] 관리자가 모든 메시지를 확인할 수 있다
