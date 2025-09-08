import 'package:delgo/data/models/auth_response.dart';
import 'package:delgo/data/models/login_model.dart';
import 'package:delgo/data/models/register_model.dart';
import 'package:delgo/data/models/verify_model.dart';

abstract class AuthRepository {
  Future<AuthResponse> login(LoginModel model);

  Future<AuthResponse> register(RegisterModel model);

  Future<AuthResponse> verify(VerifyModel model);
}
