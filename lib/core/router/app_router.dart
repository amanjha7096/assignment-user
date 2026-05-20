import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/auth/presentation/bloc/auth_state.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/profile_screen.dart';

abstract class Routes {
  static const login = '/';
  static const profile = '/profile';
}

class AppRouter {
  final AuthBloc _authBloc;
  late final GoRouter router;

  AppRouter(this._authBloc) {
    router = GoRouter(
      initialLocation: Routes.login,
      refreshListenable: _AuthChangeNotifier(_authBloc),
      redirect: (_, state) {
        final authenticated = _authBloc.state is AuthAuthenticated ||
            _authBloc.state is AuthSigningOut;
        final onLogin = state.matchedLocation == Routes.login;

        if (authenticated && onLogin) return Routes.profile;
        if (!authenticated && !onLogin) return Routes.login;
        return null;
      },
      routes: [
        GoRoute(
          path: Routes.login,
          builder: (context, _) => const LoginScreen(),
        ),
        GoRoute(
          path: Routes.profile,
          builder: (context, _) => const ProfileScreen(),
        ),
      ],
    );
  }
}

class _AuthChangeNotifier extends ChangeNotifier {
  late final StreamSubscription<AuthState> _sub;

  _AuthChangeNotifier(AuthBloc bloc) {
    _sub = bloc.stream.listen((_) => notifyListeners());
  }

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}