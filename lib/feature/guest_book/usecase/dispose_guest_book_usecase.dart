import 'package:wedding_invitation/feature/guest_book/repository/message_repository.dart';

class DisposeGuestBookUseCase {
  const DisposeGuestBookUseCase(this._repository);

  final MessageRepository _repository;

  void call() => _repository.dispose();
}
