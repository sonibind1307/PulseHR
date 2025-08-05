import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../features/auth/data/model/auth_model.dart';

part 'api_client.g.dart';

@RestApi()
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @GET("/Users/Authenticate")
  Future<AuthModel> login(
    @Query("username") String username,
    @Query("password") String password,
  ); // Replace with model
}
