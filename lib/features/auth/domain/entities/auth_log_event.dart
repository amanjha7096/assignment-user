enum AuthEventType {
  login,
  logout,
  failedAttempt;

  String get value => switch (this) {
        AuthEventType.login => 'login',
        AuthEventType.logout => 'logout',
        AuthEventType.failedAttempt => 'failed_attempt',
      };

  static AuthEventType fromValue(String value) => switch (value) {
        'login' => AuthEventType.login,
        'logout' => AuthEventType.logout,
        'failed_attempt' => AuthEventType.failedAttempt,
        _ => throw ArgumentError('Unknown auth event type: $value'),
      };
}

class AuthLogEvent {
  final String userId;
  final AuthEventType eventType;
  final String email;
  final DateTime timestamp;

  const AuthLogEvent({
    required this.userId,
    required this.eventType,
    required this.email,
    required this.timestamp,
  });
}
