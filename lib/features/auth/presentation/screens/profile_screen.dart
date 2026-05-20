import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../domain/entities/app_user.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthAuthenticated) {
          return _ProfileView(user: state.user, isSigningOut: false);
        }
        if (state is AuthSigningOut) {
          return _ProfileView(user: state.user, isSigningOut: true);
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class _ProfileView extends StatelessWidget {
  final AppUser user;
  final bool isSigningOut;
  const _ProfileView({required this.user, required this.isSigningOut});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: isSigningOut
                      ? null
                      : () => context
                          .read<AuthBloc>()
                          .add(const AuthSignOutRequested()),
                  child: Text(
                    'Sign out',
                    style: TextStyle(
                      fontSize: 13,
                      color: isSigningOut
                          ? AppColors.textMuted
                          : AppColors.textSecondary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 52),
              _Avatar(photoUrl: user.photoUrl),
              const SizedBox(height: 20),
              Text(
                user.displayName,
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                  letterSpacing: -1.0,
                  height: 1.1,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                user.email,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 20),
              const AppChip(
                icon: Icons.shield_rounded,
                label: 'Google Account',
              ),
              const Spacer(),
              _SignOutButton(isLoading: isSigningOut),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final String? photoUrl;
  const _Avatar({this.photoUrl});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 40,
      backgroundColor: AppColors.card,
      backgroundImage: photoUrl != null ? NetworkImage(photoUrl!) : null,
      child: photoUrl == null
          ? const Icon(Icons.person_rounded,
              size: 38, color: AppColors.textSecondary)
          : null,
    );
  }
}

class _SignOutButton extends StatelessWidget {
  final bool isLoading;
  const _SignOutButton({required this.isLoading});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: isLoading
              ? null
              : () => context
                  .read<AuthBloc>()
                  .add(const AuthSignOutRequested()),
          splashColor: AppColors.surface,
          highlightColor: AppColors.surface,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.border),
            ),
            alignment: Alignment.center,
            child: isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 1.5,
                      color: AppColors.textMuted,
                    ),
                  )
                : const Text(
                    'Sign Out',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.error,
                      letterSpacing: 0.1,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
