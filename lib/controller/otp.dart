import 'package:flutter/cupertino.dart';
import 'package:otpapp/model/otp_key.dart';

class OtpController {
  static ValueNotifier<List<OtpKeyModel>> otps = ValueNotifier([]);
}