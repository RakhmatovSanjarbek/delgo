class VerifyModel {
  final String phone;
  final String code;
  final String deviceType;
  final String deviceModel;
  final String deviceId;
  final String fcmToken;

  VerifyModel({
    required this.phone,
    required this.code,
    required this.deviceType,
    required this.deviceModel,
    required this.deviceId,
    required this.fcmToken,
  });

  Map<String, dynamic> toJson() => {
    "phone": phone,
    "code": code,
    "device_type": deviceType,
    "device_model": deviceModel,
    "device_id": deviceId,
    "fcm_token": fcmToken,
  };
}
