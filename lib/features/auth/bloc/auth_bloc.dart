import 'package:delgo/core/constants/constants.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/auth_response.dart';
import '../../../data/models/login_model.dart';
import '../../../data/models/register_model.dart';
import '../../../data/models/verify_model.dart';
import '../../../domain/repositories/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'auth_event.dart';

part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(AuthInitial()) {
    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final res = await repository.login(LoginModel(phone: event.phone));
        emit(AuthSuccess(res));
      } catch (e) {
        if (e.toString().contains("404")) {
          emit(AuthNeedRegister(event.phone));
        } else {
          emit(AuthFailure(e.toString()));
        }
      }
    });

    on<RegisterEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final res = await repository.register(
          RegisterModel(
            firstname: event.firstname,
            lastname: event.lastname,
            phone: event.phone,
          ),
        );
        emit(AuthSuccess(res));
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    on<VerifyEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final res = await repository.verify(
          VerifyModel(
            phone: event.phone,
            code: event.code,
            deviceType: event.deviceType,
            deviceModel: event.deviceModel,
            deviceId: event.deviceId,
            fcmToken: event.fcmToken,
          ),
        );

        if (res.token != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setString(Constants.token, res.token!);
        }

        emit(AuthSuccess(res));
      } catch (e) {
        final message = e.toString().replaceFirst("Exception: ", "");
        emit(AuthFailure(message));
      }
    });
  }
}
