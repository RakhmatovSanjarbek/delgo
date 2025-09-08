class RegisterModel {
  final String firstname;
  final String lastname;
  final String phone;

  RegisterModel({
    required this.firstname,
    required this.lastname,
    required this.phone,
  });

  Map<String, dynamic> toJson() => {
    "firstname": firstname,
    "lastname": lastname,
    "phone": phone,
  };
}
