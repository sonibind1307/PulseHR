import '../../domain/entities/login_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<LoginEntity> login(String mobile, String password) async {
    final response = await remoteDataSource.login(mobile, password);
    return LoginEntity(token: response.username!);
  }
}
