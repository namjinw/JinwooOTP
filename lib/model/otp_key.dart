class OtpKeyModel {
  final int id;
  final String keyName;
  final String otpValue;
  final String connectServer;

  OtpKeyModel({
    required this.id,
    required this.keyName,
    required this.otpValue,
    required this.connectServer,
  });

  factory fromJson(Map<String, dynamic> json) => OtpKeyModel(
    id: json['id'] ?? 0,
    keyName: json['keyName'] ?? '정의되지 않음',
    otpValue: json['otpValue'] ?? 'unknown',
    connectServer: json['connectServer'] ?? '',
  );
}
