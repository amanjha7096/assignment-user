import '../entities/auth_log_event.dart';
import '../repositories/auth_event_repository.dart';

class LogAuthEvent {
  final AuthEventRepository _repository;
  LogAuthEvent(this._repository);

  Future<void> call(AuthLogEvent event) => _repository.logEvent(event);
}
