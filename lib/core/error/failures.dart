sealed class AppFailure implements Exception {
  const AppFailure(this.message);
  final String message;
}

class NetworkFailure extends AppFailure {
  const NetworkFailure([super.message = 'Network error. Check your connection.']);
}

class AuthenticationFailure extends AppFailure {
  const AuthenticationFailure([super.message = 'Authentication failed.']);
}

class CancelledFailure extends AppFailure {
  const CancelledFailure([super.message = 'Sign-in was cancelled.']);
}

class DatabaseFailure extends AppFailure {
  const DatabaseFailure([super.message = 'Database error. Please try again.']);
}

class UnknownFailure extends AppFailure {
  const UnknownFailure([super.message = 'An unexpected error occurred.']);
}
