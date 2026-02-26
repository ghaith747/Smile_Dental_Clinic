import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'theme/app_colors.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // اسم الطبيبة
            Text(
              'Dr. Rama Alshakoush',
              style: GoogleFonts.dancingScript(
                fontSize: 28.sp,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),

            SizedBox(height: 20.h),

            // أيقونة السن
            Icon(
              FontAwesomeIcons.tooth,
              size: 130.sp,
              color: AppColors.primary,
            ),

            SizedBox(height: 20.h),

            // اسم العيادة
            Text(
              'Smile Dental Clinic',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 16.sp,
                fontWeight: FontWeight.w500,
              ),
            ),

            SizedBox(height: 10.h),
          ],
        ),
      ),
    );
  }
}
