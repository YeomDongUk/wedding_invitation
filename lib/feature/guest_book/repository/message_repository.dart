import 'dart:typed_data';

import 'package:wedding_invitation/feature/guest_book/model/message_model.dart';

abstract class MessageRepository {
  Future<List<MessageModel>> fetchMessages();

  Future<void> submitMessage({
    required String content,
    Uint8List? imageBytes,
    String? imageExtension,
  });

  Stream<MessageModel> subscribeToNewMessages();

  void dispose();
}
