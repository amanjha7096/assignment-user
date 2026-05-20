import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class GetCurrentUser {
  final AuthRepository _repository;
  GetCurrentUser(this._repository);

  AppUser? call() => _repository.getCurrentUser();
}
