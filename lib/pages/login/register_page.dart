import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hi_ben/common/widget/text_view.dart';
import 'register_controller.dart';

class RegisterPage extends StatelessWidget {
  RegisterPage({super.key});

  final RegisterController controller = Get.put(RegisterController());

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 30.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 60.h),
            TextView("Register", color: Color(0xff172A88), fontSize: 40, fontWeight: FontWeight.w200),
            TextView("create account", color: Color(0xff90969D), fontSize: 19, fontWeight: FontWeight.w300),
            SizedBox(height: 60.h),
            GestureDetector(
              onTap: controller.onClickSignUp,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  height: 42,
                  color: Color(0xff172a88),
                  child: TextView("Sign up", fontSize: 14, color: Colors.white, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
