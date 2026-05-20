import 'package:firebase_auth/firebase_auth.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _dataSource;
  AuthRepositoryImpl(this._dataSource);

  @override
  Future<AppUser> signInWithGoogle() async {
    try {
      return await _dataSource.signInWithGoogle();
    } on FirebaseAuthException catch (e) {
      throw AuthenticationFailure(e.message ?? 'Firebase authentication failed.');
    } catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('cancel') || msg.contains('sign_in_cancel')) {
        throw const CancelledFailure();
      }
      throw UnknownFailure(e.toString());
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _dataSource.signOut();
    } catch (_) {
      throw const UnknownFailure('Sign-out failed. Please try again.');
    }
  }

  @override
  AppUser? getCurrentUser() => _dataSource.getCurrentUser();
}
