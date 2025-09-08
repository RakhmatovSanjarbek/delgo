part of 'auth_bloc.dart';

abstract class AuthEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginEvent extends AuthEvent {
  final String phone;

  LoginEvent(this.phone);
}

class RegisterEvent extends AuthEvent {
  final String firstname;
  final String lastname;
  final String phone;

  RegisterEvent(this.firstname, this.lastname, this.phone);
}

class VerifyEvent extends AuthEvent {
  final String phone;
  final String code;
  final String deviceType;
  final String deviceModel;
  final String deviceId;
  final String fcmToken;

  VerifyEvent(
    this.phone,
    this.code,
    this.deviceType,
    this.deviceModel,
    this.deviceId,
    this.fcmToken,
  );
}
