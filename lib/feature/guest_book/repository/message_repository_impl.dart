import 'dart:async';
import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:wedding_invitation/common/supabase_client.dart';
import 'package:wedding_invitation/feature/guest_book/model/message_model.dart';
import 'package:wedding_invitation/feature/guest_book/repository/message_repository.dart';
import 'package:wedding_invitation/common/session_util.dart';

class MessageRepositoryImpl implements MessageRepository {
  static const _table = String.fromEnvironment(
    'MESSAGES_TABLE',
    defaultValue: 'messages_dev',
  );
  static const _bucket = 'message-images';

  final _controller = StreamController<MessageModel>.broadcast();
  RealtimeChannel? _channel;

  @override
  Future<List<MessageModel>> fetchMessages() async {
    final data = await supabase
        .from(_table)
        .select('id, session_id, content, image_url, created_at')
        .order('created_at');
    return (data as List).map((e) => MessageModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  @override
  Future<void> submitMessage({
    required String content,
    Uint8List? imageBytes,
    String? imageExtension,
  }) async {
    String? imageUrl;

    if (imageBytes != null && imageExtension != null) {
      final fileName = '${const Uuid().v4()}.$imageExtension';
      await supabase.storage.from(_bucket).uploadBinary(fileName, imageBytes);
      imageUrl = supabase.storage.from(_bucket).getPublicUrl(fileName);
    }

    await supabase.from(_table).insert({
      'session_id': SessionUtil.getSessionId(),
      'content': content,
      'image_url': imageUrl,
    });
  }

  @override
  Stream<MessageModel> subscribeToNewMessages() {
    _channel = supabase
        .channel(_table)
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: _table,
          callback: (payload) => _controller.add(MessageModel.fromJson(payload.newRecord)),
        )
        .subscribe((status, error) {
          // ignore: avoid_print
          print('[Realtime] status=$status error=$error');
        });
    return _controller.stream;
  }

  @override
  void dispose() {
    unawaited(_channel?.unsubscribe() ?? Future<void>.value());
    unawaited(_controller.close());
  }
}
