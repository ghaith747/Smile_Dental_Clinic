import 'package:flutter/material.dart';
import 'package:smile_dental_clinic/core/theme/app_theme.dart';
import 'package:smile_dental_clinic/main_layout.dart';
import 'splashscreen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main() {
  runApp(SmileDentalClinicApp());
}

class SmileDentalClinicApp extends StatelessWidget {
  const SmileDentalClinicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Smile Dental Clinic',
          theme: AppTheme.lightTheme,
          home: const SplashScreen(),
          routes: {"/home": (context) => const MainLayout()},
        );
      },
    );
  }
}
