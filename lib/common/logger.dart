import 'package:get/get_core/src/get_main.dart';

class HiLog {
  static String get stackTrace {
    String callerInfo = "";
    final stackTrace = StackTrace.current.toString().split("\n");
    if (stackTrace.length >= 3) {
      callerInfo = stackTrace[2];
      callerInfo = callerInfo.replaceAll("#2", "");
      callerInfo = callerInfo.replaceAll(".<anonymous closure>", "");
      callerInfo = callerInfo.trim();
    }
    return callerInfo;
  }

  static i(String? str) {
    Get.log("✅$stackTrace $str");
  }

  static e(String? str) {
    Get.log("‼️$stackTrace, $str", isError: true);
  }
}
