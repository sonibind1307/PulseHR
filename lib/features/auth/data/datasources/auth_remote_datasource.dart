import '../../../../core/services/api_client.dart';
import '../model/auth_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthModel> login(String username, String password);
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl(this.apiClient);

  @override
  Future<AuthModel> login(String username, String password) {
    return apiClient.login(username, password);
  }
}
