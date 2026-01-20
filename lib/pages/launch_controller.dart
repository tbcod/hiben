import 'package:get/get.dart';
import 'package:hi_ben/common/logger.dart';
import 'package:hi_ben/pages/login/login_page.dart';
import 'package:tuya_home_sdk_flutter/tuya_home_sdk_flutter.dart';

class LaunchController extends GetxController {
  @override
  void onReady() {
    TuyaHomeSdkFlutter.instance.initSdk(
        '87uk9mnjyysxhr7svj5y',
        'cc5pst9j78ffa4pjfnumcdrcwngudtse',
        'appssmart',
        isDebug: true
    ).then((v){
      HiLog.i('SDK initialized successfully');
    });
    Get.offAll(() => LoginPage(), duration: Duration.zero);
    super.onReady();
  }
}
