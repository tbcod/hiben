import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hi_ben/common/toast.dart';
import 'package:hi_ben/pages/home/home_page.dart';
import 'package:tuya_home_sdk_flutter/tuya_home_sdk_flutter.dart';

class LoginController extends GetxController {
  String? username;
  String? password;

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

  onClickLogin() async {
    if (username == null) return;
    if (password == null) return;
    toast.showLoading();
    var res = await TuyaHomeSdkFlutter.instance.loginWithUserName(
      username: username!,
      password: password!,
      countryCode: "+2",
    );
    toast.dismiss();
    if (res == 'suc') {
      toast.showToast("Login Success!");
      Get.offAll(() => HomePage(), duration: Duration.zero);
    } else {
      toast.showToast("Login failed!${res.toString()}");
    }
  }
}
