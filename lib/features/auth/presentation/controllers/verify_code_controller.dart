import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class VerifyCodeController extends GetxController {
  final otp1 = TextEditingController();
  final otp2 = TextEditingController();
  final otp3 = TextEditingController();
  final otp4 = TextEditingController();
  final otp5 = TextEditingController();
  final otp6 = TextEditingController();

  String onVerify() {
    return otp1.text +
        otp2.text +
        otp3.text +
        otp4.text +
        otp5.text +
        otp6.text;
  }

  @override
  void onReady() {
    super.onReady();
  }
}
