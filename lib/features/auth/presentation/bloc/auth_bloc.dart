import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/entities/auth_log_event.dart';
import '../../domain/usecases/get_current_user.dart';
import '../../domain/usecases/log_auth_event.dart';
import '../../domain/usecases/sign_in_with_google.dart';
import '../../domain/usecases/sign_out.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final GetCurrentUser _getCurrentUser;
  final SignInWithGoogle _signInWithGoogle;
  final SignOut _signOut;
  final LogAuthEvent _logAuthEvent;

  AuthBloc({
    required GetCurrentUser getCurrentUser,
    required SignInWithGoogle signInWithGoogle,
    required SignOut signOut,
    required LogAuthEvent logAuthEvent,
  })  : _getCurrentUser = getCurrentUser,
        _signInWithGoogle = signInWithGoogle,
        _signOut = signOut,
        _logAuthEvent = logAuthEvent,
        super(const AuthInitial()) {
    on<AuthCheckRequested>(_onCheckAuth);
    on<AuthSignInRequested>(_onSignIn);
    on<AuthSignOutRequested>(_onSignOut);
    add(const AuthCheckRequested());
  }

  void _onCheckAuth(AuthCheckRequested event, Emitter<AuthState> emit) {
    final user = _getCurrentUser();
    if (user != null) {
      emit(AuthAuthenticated(user));
    } else {
      emit(const AuthUnauthenticated());
    }
  }

  Future<void> _onSignIn(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    try {
      final AppUser user = await _signInWithGoogle();
      await _logAuthEvent(AuthLogEvent(
        userId: user.uid,
        eventType: AuthEventType.login,
        email: user.email,
        timestamp: DateTime.now(),
      ));
      emit(AuthAuthenticated(user));
    } catch (e) {
      await _logAuthEvent(AuthLogEvent(
        userId: 'unknown',
        eventType: AuthEventType.failedAttempt,
        email: 'unknown',
        timestamp: DateTime.now(),
      ));
      final message = e is AppFailure ? e.message : 'Sign-in failed.';
      emit(AuthFailure(message));
    }
  }

  Future<void> _onSignOut(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    final currentState = state;
    if (currentState is AuthAuthenticated) {
      emit(AuthSigningOut(currentState.user));
      await _logAuthEvent(AuthLogEvent(
        userId: currentState.user.uid,
        eventType: AuthEventType.logout,
        email: currentState.user.email,
        timestamp: DateTime.now(),
      ));
    }
    await _signOut();
    emit(const AuthUnauthenticated());
  }
}
