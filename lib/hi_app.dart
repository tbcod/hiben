import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:hi_ben/pages/launch_page.dart';

class HiApp extends StatelessWidget {
  const HiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      splitScreenMode: true,
      minTextAdapt: true,
      designSize: const Size(375.0, 812.0),
      builder: (context, child) {
        return GetMaterialApp(
          title: "HiBen",
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.light,
            primaryColor: Colors.black,
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
            splashFactory: NoSplash.splashFactory,
            highlightColor: Colors.transparent,
            useMaterial3: true,
          ),
          home: LaunchPage(),
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1)),
              child: FlutterSmartDialog(child: child),
            );
          },
        );
      },
    );
  }
}
