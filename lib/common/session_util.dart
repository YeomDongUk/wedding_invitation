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
