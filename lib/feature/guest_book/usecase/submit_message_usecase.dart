import 'dart:typed_data';

import 'package:wedding_invitation/feature/guest_book/repository/message_repository.dart';

class SubmitMessageUseCase {
  const SubmitMessageUseCase(this._repository);

  final MessageRepository _repository;

  Future<void> call({
    required String content,
    Uint8List? imageBytes,
    String? imageExtension,
  }) =>
      _repository.submitMessage(
        content: content,
        imageBytes: imageBytes,
        imageExtension: imageExtension,
      );
}
