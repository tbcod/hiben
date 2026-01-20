import 'package:get/get.dart';
import 'package:hi_ben/common/toast.dart';
import 'package:hi_ben/pages/home/home_page.dart';
import 'package:tuya_home_sdk_flutter/tuya_home_sdk_flutter.dart';

class RegisterController extends GetxController {
  String? email = "837720704@qq.com";
  String? password;
  String? code;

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

  onClickSend() {
    if (email == null) {
      toast.showToast('Please input email');
      return;
    }
    if (!isValidEmail(email!)) {
      toast.showToast('Invalid email format');
      return;
    }
    TuyaHomeSdkFlutter.instance.sendVerifyCodeWithUserName(username: email!, countryCode: '+2', type: 1).then((v) {
      if (v) {
        toast.showToast('Code sent successfully');
      }
    });
  }

  onClickSignUp() {
    TuyaHomeSdkFlutter.instance
        .registerByUserName(username: email!, countryCode: '+2', code: code!, password: password!)
        .then((v) {
          if (v) {
            Get.offAll(() => HomePage());
          }
        });
  }

  bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }
}
