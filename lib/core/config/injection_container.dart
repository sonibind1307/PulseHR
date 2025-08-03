import 'package:get_it/get_it.dart';

import '../services/api_client.dart';
import '../services/dio_provider.dart';


final sl = GetIt.instance;

Future<void> init() async {
  // Global Dio instance
  final dio = DioProvider.createDio();

  // Register Dio and ApiClient
  sl.registerLazySingleton(() => dio);
  sl.registerLazySingleton<ApiClient>(() => ApiClient(sl(), baseUrl: "https://your-api.com/api"));
}
