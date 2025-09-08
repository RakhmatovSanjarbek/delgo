import 'package:delgo/core/network/api_client.dart';
import 'package:delgo/data/models/auth_response.dart';
import 'package:delgo/data/models/login_model.dart';
import 'package:delgo/data/models/register_model.dart';
import 'package:delgo/data/models/verify_model.dart';

class AuthRemoteDataSource {
  final ApiClient client;

  AuthRemoteDataSource(this.client);

  Future<AuthResponse> login(LoginModel model) async {
    final res = await client.post(
      "/api/mobile-client/login",
      body: model.toJson(),
    );
    return AuthResponse.fromJson(res);
  }

  Future<AuthResponse> register(RegisterModel model) async {
    final res = await client.post(
      "/api/mobile-client/register",
      body: model.toJson(),
    );
    return AuthResponse.fromJson(res);
  }

  Future<AuthResponse> verify(VerifyModel model) async {
    final res = await client.post(
      "/api/mobile-client/verify-code",
      body: model.toJson(),
    );
    return AuthResponse.fromJson(res);
  }
}