  // lib/core/di/injection.dart
  import 'package:dio/dio.dart';
  import 'package:flutter_secure_storage/flutter_secure_storage.dart';
  import 'package:get_it/get_it.dart';

  import '../config/app_config.dart';
  import '../network/frappe_client.dart';
  import '../security/token_manager.dart';
  import '../../features/auth/data/auth_remote_datasource.dart';
  import '../../features/auth/data/auth_repository_impl.dart';
  import '../../features/auth/domain/i_auth_repository.dart';
  import '../../features/auth/presentation/bloc/auth_bloc.dart';
  import '../../features/home/data/home_remote_datasource.dart';
  import '../../features/home/data/home_repository_impl.dart';
  import '../../features/home/domain/i_home_repository.dart';
  import '../../features/home/presentation/cubit/home_cubit.dart';

  final getIt = GetIt.instance;

  Future<void> configureDependencies({required AppConfig config}) async {

    // Secure Storage
    getIt.registerLazySingleton<FlutterSecureStorage>(
          () => const FlutterSecureStorage(),
    );

    // Token Manager
    getIt.registerLazySingleton<TokenManager>(
          () => TokenManager(getIt<FlutterSecureStorage>()),
    );

    // Dio — configured with auth interceptor
    getIt.registerLazySingleton<Dio>(
          () => createFrappeClient(
        baseUrl: config.baseUrl,
        tokenManager: getIt<TokenManager>(),
      ),
    );

    // Auth datasource
    getIt.registerLazySingleton<AuthRemoteDatasource>(
          () => AuthRemoteDatasourceImpl(getIt<Dio>()),
    );

    // Auth repository
    getIt.registerLazySingleton<IAuthRepository>(
          () => AuthRepositoryImpl(
        getIt<AuthRemoteDatasource>(),
        getIt<TokenManager>(),
      ),
    );

    // AuthBloc
    getIt.registerFactory<AuthBloc>(
          () => AuthBloc(getIt<IAuthRepository>()),
    );

    // Home datasource
    getIt.registerLazySingleton<HomeRemoteDatasource>(
          () => HomeRemoteDatasourceImpl(getIt<Dio>()),
    );

    // Home repository
    getIt.registerLazySingleton<IHomeRepository>(
          () => HomeRepositoryImpl(getIt<HomeRemoteDatasource>()),
    );

    // HomeCubit
    getIt.registerFactory<HomeCubit>(
          () => HomeCubit(getIt<IHomeRepository>()),
    );
  }