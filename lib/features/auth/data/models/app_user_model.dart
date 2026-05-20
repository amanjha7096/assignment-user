import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../../domain/entities/app_user.dart';

class AppUserModel extends AppUser {
  const AppUserModel({
    required super.uid,
    required super.displayName,
    required super.email,
    super.photoUrl,
  });

  factory AppUserModel.fromFirebaseUser(fb.User user) {
    return AppUserModel(
      uid: user.uid,
      displayName: user.displayName ?? 'Unknown',
      email: user.email ?? '',
      photoUrl: user.photoURL,
    );
  }
}
