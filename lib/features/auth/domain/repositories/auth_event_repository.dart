import '../entities/auth_log_event.dart';

abstract class AuthEventRepository {
  Future<void> logEvent(AuthLogEvent event);
}
