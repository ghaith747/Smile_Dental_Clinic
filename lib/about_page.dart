import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'theme/app_colors.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.r)),
        ),
        title: Text(
          'About',
          style: GoogleFonts.dancingScript(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),

      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.w),

            child: SingleChildScrollView(
              // ← الحل الذي يمنع اختفاء المحتوى
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ListTile(
                    leading: Icon(
                      Icons.person,
                      color: Colors.blue,
                      size: 26.sp,
                    ),
                    title: Text(
                      "Dr. Rama Alshakoush",
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  SizedBox(height: 12.h),

                  ListTile(
                    leading: Icon(
                      Icons.phone,
                      color: Colors.green,
                      size: 24.sp,
                    ),
                    title: InkWell(
                      onTap: () async {
                        final Uri phoneUri = Uri(
                          scheme: 'tel',
                          path: '+963991079352',
                        );
                        await launchUrl(phoneUri);
                      },
                      child: Text(
                        "Phone: +963991079352",
                        style: TextStyle(fontSize: 16.sp, color: Colors.blue),
                      ),
                    ),
                  ),

                  ListTile(
                    leading: Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 24.sp,
                    ),
                    title: InkWell(
                      onTap: () async {
                        final Uri url = Uri.parse(
                          "https://www.google.com/maps/search/?api=1&query=Damascus,Syria",
                        );
                        await launchUrl(
                          url,
                          mode: LaunchMode.externalApplication,
                        );
                      },
                      child: Text(
                        "Address: Damascus, Syria",
                        style: TextStyle(fontSize: 16.sp, color: Colors.blue),
                      ),
                    ),
                  ),

                  ListTile(
                    leading: Icon(
                      Icons.location_on,
                      color: Colors.red,
                      size: 24.sp,
                    ),
                    title: InkWell(
                      onTap: () async {
                        final Uri url = Uri.parse(
                          "https://www.google.com/maps/search/?api=1&query=Arab+International+University+Syria",
                        );
                        await launchUrl(
                          url,
                          mode: LaunchMode.externalApplication,
                        );
                      },
                      child: Text(
                        "AIU University (Arab International University)",
                        style: TextStyle(fontSize: 16.sp, color: Colors.blue),
                      ),
                    ),
                  ),

                  ListTile(
                    leading: Icon(
                      Icons.camera_alt,
                      color: Colors.purple,
                      size: 24.sp,
                    ),
                    title: InkWell(
                      onTap: () async {
                        final Uri url = Uri.parse(
                          "https://www.instagram.com/ramashakoush?igsh=OHN0b3RlaXBjN3Ru",
                        );
                        await launchUrl(
                          url,
                          mode: LaunchMode.externalApplication,
                        );
                      },
                      child: Text(
                        "Instagram: @ramashakoush",
                        style: TextStyle(fontSize: 16.sp, color: Colors.blue),
                      ),
                    ),
                  ),

                  SizedBox(height: 16.h),

                  ListTile(
                    leading: Icon(
                      Icons.medical_services,
                      color: Colors.teal,
                      size: 24.sp,
                    ),
                    title: Text(
                      "General Dentist",
                      style: TextStyle(fontSize: 16.sp),
                    ),
                  ),

                  ListTile(
                    leading: Icon(
                      Icons.message,
                      color: Colors.orange,
                      size: 24.sp,
                    ),
                    title: Text(
                      "Our mission is to give you a healthy and beautiful smile.",
                      style: TextStyle(fontSize: 16.sp),
                    ),
                  ),

                  ListTile(
                    leading: Icon(
                      Icons.access_time,
                      color: Colors.brown,
                      size: 24.sp,
                    ),
                    title: Text(
                      "Working Hours: Sat–Thu, 10:00 AM – 5:00 PM",
                      style: TextStyle(fontSize: 16.sp),
                    ),
                  ),

                  SizedBox(height: 20.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
