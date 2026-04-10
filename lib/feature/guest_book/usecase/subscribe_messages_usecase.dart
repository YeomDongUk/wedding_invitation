import 'package:wedding_invitation/feature/guest_book/model/message_model.dart';
import 'package:wedding_invitation/feature/guest_book/repository/message_repository.dart';

class SubscribeMessagesUseCase {
  const SubscribeMessagesUseCase(this._repository);

  final MessageRepository _repository;

  Stream<MessageModel> call() => _repository.subscribeToNewMessages();
}
