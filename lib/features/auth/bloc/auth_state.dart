part of 'auth_bloc.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {}
class AuthLoading extends AuthState {}
class AuthSuccess extends AuthState {
  final AuthResponse response;
  AuthSuccess(this.response);
}
class AuthFailure extends AuthState {
  final String error;
  AuthFailure(this.error);
}
class AuthNeedRegister extends AuthState {
  final String phone;
  AuthNeedRegister(this.phone);
}
