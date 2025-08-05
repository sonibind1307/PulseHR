import 'package:get_it/get_it.dart';

import '../../features/auth/data/datasources/auth_remote_datasource.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../services/api_client.dart';
import '../services/dio_provider.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Global Dio instance
  final dio = DioProvider.createDio();

  // Register Dio and ApiClient
  sl.registerLazySingleton(() => dio);
  sl.registerLazySingleton<ApiClient>(
      () => ApiClient(sl(), baseUrl: "https://your-api.com/api"));
  sl.registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(sl()));
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));
  sl.registerLazySingleton(() => LoginUseCase(sl()));
}
