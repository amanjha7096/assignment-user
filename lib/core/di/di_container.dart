import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasources/auth_event_datasource.dart';
import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_event_repository_impl.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_event_repository.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/get_current_user.dart';
import '../../features/auth/domain/usecases/log_auth_event.dart';
import '../../features/auth/domain/usecases/sign_in_with_google.dart';
import '../../features/auth/domain/usecases/sign_out.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../config/app_config.dart';
import '../router/app_router.dart';

final GetIt sl = GetIt.instance;

void setupLocator({AppConfig config = const ProductionConfig()}) {
  sl.registerSingleton<AppConfig>(config);

  sl.registerLazySingleton<AuthEventDataSource>(
    () => AuthEventDataSourceImpl(
      FirebaseFirestore.instance,
      collection: sl<AppConfig>().authEventsCollection,
    ),
  );
  sl.registerLazySingleton<AuthEventRepository>(
    () => AuthEventRepositoryImpl(sl<AuthEventDataSource>()),
  );
  sl.registerLazySingleton(() => LogAuthEvent(sl<AuthEventRepository>()));

  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(FirebaseAuth.instance),
  );
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
  );
  sl.registerLazySingleton(() => GetCurrentUser(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignInWithGoogle(sl<AuthRepository>()));
  sl.registerLazySingleton(() => SignOut(sl<AuthRepository>()));

  sl.registerSingleton<AuthBloc>(AuthBloc(
    getCurrentUser: sl<GetCurrentUser>(),
    signInWithGoogle: sl<SignInWithGoogle>(),
    signOut: sl<SignOut>(),
    logAuthEvent: sl<LogAuthEvent>(),
  ));
  sl.registerSingleton<AppRouter>(AppRouter(sl<AuthBloc>()));
}
