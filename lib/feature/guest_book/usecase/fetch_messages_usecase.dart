import 'package:wedding_invitation/feature/guest_book/model/message_model.dart';
import 'package:wedding_invitation/feature/guest_book/repository/message_repository.dart';

class FetchMessagesUseCase {
  const FetchMessagesUseCase(this._repository);

  final MessageRepository _repository;

  Future<List<MessageModel>> call() => _repository.fetchMessages();
}
