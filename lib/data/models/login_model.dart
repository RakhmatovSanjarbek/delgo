class LoginModel {
  final String phone;

  LoginModel({required this.phone});

  Map<String, dynamic> toJson() => {"phone": phone};
}
