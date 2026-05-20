import '../../domain/entities/auth_log_event.dart';
import '../../domain/repositories/auth_event_repository.dart';
import '../datasources/auth_event_datasource.dart';
import '../models/auth_event_model.dart';

class AuthEventRepositoryImpl implements AuthEventRepository {
  final AuthEventDataSource _dataSource;
  AuthEventRepositoryImpl(this._dataSource);

  @override
  Future<void> logEvent(AuthLogEvent event) async {
    try {
      await _dataSource.logEvent(AuthEventModel(
        userId: event.userId,
        eventType: event.eventType,
        email: event.email,
        timestamp: event.timestamp,
      ).toMap());
    } catch (_) {
      // Event logging is non-fatal; a write failure must not surface to the user.
    }
  }
}
