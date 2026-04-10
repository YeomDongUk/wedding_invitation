# Design: 청첩장 축하의 한마디 기능

## Executive Summary

| 항목 | 내용 |
|------|------|
| Feature | 청첩장 축하의 한마디 (Supabase) |
| Plan 문서 | `docs/01-plan/features/congratulatory-message.plan.md` |
| 설계일 | 2026-04-10 |

### Value Delivered

| 관점 | 내용 |
|------|------|
| **Problem** | GuestBookView가 스켈레톤 상태로 기능 없음 |
| **Solution** | UseCase + Repository 패턴으로 로직을 View와 완전히 분리 |
| **Function UX Effect** | View는 UseCase 호출만 하면 되므로 UI 작업 독립적으로 가능 |
| **Core Value** | 테스트 가능하고 교체 가능한 클린 아키텍처 |

---

## 1. 아키텍처 구조

```
View Layer (사용자 작성)
    │  UseCase 호출만
    ▼
UseCase Layer        ← 비즈니스 로직
    │  Repository 인터페이스 사용
    ▼
Repository Layer     ← 데이터 접근 추상화 (interface + impl)
    │
    ▼
Supabase (DB + Storage + Realtime)
```

### 레이어 책임

| 레이어 | 책임 | View가 알아야 하는가 |
|--------|------|---------------------|
| UseCase | 단일 비즈니스 동작 | O (호출 대상) |
| Repository (abstract) | 데이터 접근 계약 | X |
| Repository (impl) | Supabase 실제 구현 | X |
| Model | 데이터 구조 | O (데이터 타입) |
| SessionUtil | localStorage session_id | X (UseCase 내부 사용) |

---

## 2. 파일 구조 (신규 생성)

```
lib/
├── common/
│   └── supabase_client.dart                          # supabase 싱글톤 export
└── feature/
    └── guest_book/
        ├── model/
        │   └── message_model.dart                    # 데이터 클래스
        ├── session_util.dart                          # localStorage session_id
        ├── repository/
        │   ├── message_repository.dart               # abstract interface
        │   └── message_repository_impl.dart          # Supabase 구현체
        └── usecase/
            ├── fetch_messages_usecase.dart
            ├── submit_message_usecase.dart
            └── subscribe_messages_usecase.dart
```

### 수정 파일

| 파일 | 변경 내용 |
|------|----------|
| `pubspec.yaml` | `supabase_flutter`, `uuid`, `file_picker` 추가 |
| `lib/main.dart` | `Supabase.initialize()` async 초기화 추가 |

---

## 3. 모델

### MessageModel

```dart
// lib/feature/guest_book/model/message_model.dart
class MessageModel {
  final String id;
  final String sessionId;
  final String content;
  final String? imageUrl;
  final DateTime createdAt;

  const MessageModel({
    required this.id,
    required this.sessionId,
    required this.content,
    this.imageUrl,
    required this.createdAt,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
    id: json['id'] as String,
    sessionId: json['session_id'] as String,
    content: json['content'] as String,
    imageUrl: json['image_url'] as String?,
    createdAt: DateTime.parse(json['created_at'] as String),
  );
}
```

---

## 4. SessionUtil

```dart
// lib/feature/guest_book/session_util.dart
import 'package:uuid/uuid.dart';
import 'package:web/web.dart' as web;

abstract class SessionUtil {
  static String getSessionId() {
    final storage = web.window.localStorage;
    var id = storage.getItem('session_id');
    if (id == null || id.isEmpty) {
      id = const Uuid().v4();
      storage.setItem('session_id', id);
    }
    return id;
  }
}
```

---

## 5. Repository Layer

### MessageRepository (abstract)

```dart
// lib/feature/guest_book/repository/message_repository.dart
import '../model/message_model.dart';

abstract class MessageRepository {
  Future<List<MessageModel>> fetchMessages();

  Future<void> submitMessage({
    required String content,
    List<int>? imageBytes,
    String? imageExtension,
  });

  Stream<MessageModel> subscribeToNewMessages();

  void dispose();
}
```

### MessageRepositoryImpl

```dart
// lib/feature/guest_book/repository/message_repository_impl.dart
import 'dart:async';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:wedding_invitation/common/supabase_client.dart';
import '../model/message_model.dart';
import '../session_util.dart';
import 'message_repository.dart';

class MessageRepositoryImpl implements MessageRepository {
  final _controller = StreamController<MessageModel>.broadcast();
  RealtimeChannel? _channel;

  @override
  Future<List<MessageModel>> fetchMessages() async {
    final data = await supabase
        .from('messages')
        .select('id, session_id, content, image_url, created_at')
        .order('created_at', ascending: false);
    return (data as List)
        .map((e) => MessageModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> submitMessage({
    required String content,
    List<int>? imageBytes,
    String? imageExtension,
  }) async {
    String? imageUrl;
    if (imageBytes != null && imageExtension != null) {
      final fileName = '${const Uuid().v4()}.$imageExtension';
      await supabase.storage
          .from('message-images')
          .uploadBinary(fileName, imageBytes);
      imageUrl = supabase.storage
          .from('message-images')
          .getPublicUrl(fileName);
    }
    await supabase.from('messages').insert({
      'session_id': SessionUtil.getSessionId(),
      'content': content,
      'image_url': imageUrl,
    });
  }

  @override
  Stream<MessageModel> subscribeToNewMessages() {
    _channel = supabase
        .channel('messages')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: 'messages',
          callback: (payload) =>
              _controller.add(MessageModel.fromJson(payload.newRecord)),
        )
        .subscribe();
    return _controller.stream;
  }

  @override
  void dispose() {
    _channel?.unsubscribe();
    _controller.close();
  }
}
```

---

## 6. UseCase Layer

### FetchMessagesUseCase

```dart
// lib/feature/guest_book/usecase/fetch_messages_usecase.dart
import '../model/message_model.dart';
import '../repository/message_repository.dart';

class FetchMessagesUseCase {
  const FetchMessagesUseCase(this._repository);
  final MessageRepository _repository;

  Future<List<MessageModel>> call() => _repository.fetchMessages();
}
```

### SubmitMessageUseCase

```dart
// lib/feature/guest_book/usecase/submit_message_usecase.dart
import '../repository/message_repository.dart';

class SubmitMessageUseCase {
  const SubmitMessageUseCase(this._repository);
  final MessageRepository _repository;

  Future<void> call({
    required String content,
    List<int>? imageBytes,
    String? imageExtension,
  }) => _repository.submitMessage(
        content: content,
        imageBytes: imageBytes,
        imageExtension: imageExtension,
      );
}
```

### SubscribeMessagesUseCase

```dart
// lib/feature/guest_book/usecase/subscribe_messages_usecase.dart
import '../model/message_model.dart';
import '../repository/message_repository.dart';

class SubscribeMessagesUseCase {
  const SubscribeMessagesUseCase(this._repository);
  final MessageRepository _repository;

  Stream<MessageModel> call() => _repository.subscribeToNewMessages();
}
```

---

## 7. supabase_client.dart

```dart
// lib/common/supabase_client.dart
import 'package:supabase_flutter/supabase_flutter.dart';

final supabase = Supabase.instance.client;
```

---

## 8. View에서 사용하는 방법 (참고용)

View는 직접 구현하므로 참고만.

```dart
// View에서 의존성 직접 생성 (별도 DI 라이브러리 없음)
final _repo = MessageRepositoryImpl();
final _fetchMessages = FetchMessagesUseCase(_repo);
final _submitMessage = SubmitMessageUseCase(_repo);
final _subscribeMessages = SubscribeMessagesUseCase(_repo);

// "내 메시지" 구분 시
SessionUtil.getSessionId() == message.sessionId
```

---

## 9. 환경 분리 전략

Supabase 프로젝트는 하나. 같은 프로젝트 안에서 테이블 2개로 분리.

| 테이블 | 용도 |
|--------|------|
| `messages_dev` | 개발/테스트 (기본값) |
| `messages` | 실제 하객용 (청첩장 배포 후) |

`--dart-define=MESSAGES_TABLE` 로 테이블명 주입. Repository에서 상수로 참조.

```bash
# 개발 실행 (기본값: messages_dev)
flutter run -d chrome \
  --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJxxx...

# 실제 배포 빌드
flutter build web \
  --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=eyJxxx... \
  --dart-define=MESSAGES_TABLE=messages
```

`MessageRepositoryImpl` 에서 참조:
```dart
static const _table = String.fromEnvironment(
  'MESSAGES_TABLE',
  defaultValue: 'messages_dev',
);
```

> Supabase Dashboard에서 `messages_dev`, `messages` 두 테이블 모두 동일한 스키마와 RLS 정책으로 생성.

---

## 10. pubspec.yaml 변경 사항

```yaml
dependencies:
  # 추가
  supabase_flutter: ^2.0.0   # Supabase DB + Storage + Realtime
  uuid: ^4.0.0                # session_id UUID 생성
  file_picker: ^8.0.0         # 이미지 파일 선택 (Web 지원)
```

---

## 11. main.dart 변경 사항

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: const String.fromEnvironment('SUPABASE_URL'),
    anonKey: const String.fromEnvironment('SUPABASE_ANON_KEY'),
  );
  runApp(const MyApp());
}
```

---

## 11. 완료 기준

- [ ] `MessageRepository` abstract 인터페이스 정의
- [ ] `MessageRepositoryImpl` Supabase 구현체 완성
- [ ] 3개 UseCase 단일 책임 구현
- [ ] `SessionUtil.getSessionId()` localStorage 연동
- [ ] `dispose()` 호출 시 Realtime 채널 해제 + Stream 닫힘
- [ ] `flutter analyze` 경고 없음
