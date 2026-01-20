import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';

HiDialog toast = HiDialog.instance;

class HiDialog {
  static final HiDialog instance = HiDialog._();

  HiDialog._();

  Future<void> showLoading({String? msg, bool canDismiss = false}) async {
    await SmartDialog.showLoading(
      builder: (context) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(12.0)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(Colors.white)),
              //msg
              if (msg != null)
                Container(
                  margin: const EdgeInsets.only(top: 20),
                  child: Text(
                    msg,
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
            ],
          ),
        );
      },
      maskColor: Colors.black26,
      clickMaskDismiss: canDismiss,
    );
  }

  Future<void> showToast(String msg, {String? img, Alignment alignment = Alignment.center, int milliseconds = 2000}) async {
    await SmartDialog.showToast("",
        clickMaskDismiss: true,
        maskColor: Colors.black45,
        displayTime: Duration(milliseconds: milliseconds),
        animationType: SmartAnimationType.centerScale_otherSlide,
        displayType: SmartToastType.onlyRefresh,
        animationTime: const Duration(milliseconds: 350),
        alignment: alignment, builder: (context) {
          return Center(
            child: Container(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), color: const Color(0xff233036)),
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (img != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Image.asset(img, width: 28, height: 28),
                    ),
                  Container(
                    constraints: const BoxConstraints(maxWidth: 230),
                    child: Text(
                      msg,
                      maxLines: 4,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
              ),
            ),
          );
        });
  }

  Future<void> showDialog(Widget widget, {bool canDismiss = true, VoidCallback? onMask}) async {
    await SmartDialog.show(
        maskColor: Colors.black45,
        alignment: Alignment.center,
        animationType: SmartAnimationType.fade,
        animationTime: const Duration(milliseconds: 250),
        clickMaskDismiss: canDismiss,
        onMask: onMask,
        builder: (BuildContext context) {
          return widget;
        });
  }

  Future<void> dismiss() async {
    await SmartDialog.dismiss();
  }
}
