import 'package:delgo/data/datasources/auth_remote_data_source.dart';
import 'package:delgo/data/models/auth_response.dart';
import 'package:delgo/data/models/login_model.dart';
import 'package:delgo/data/models/register_model.dart';
import 'package:delgo/data/models/verify_model.dart';
import 'package:delgo/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<AuthResponse> login(LoginModel model) async {
    return await remote.login(model);
  }

  @override
  Future<AuthResponse> register(RegisterModel model) async {
    return await remote.register(model);
  }

  @override
  Future<AuthResponse> verify(VerifyModel model) async {
    return await remote.verify(model);
  }
}
