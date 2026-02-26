import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'theme/app_colors.dart';

class TipsPage extends StatefulWidget {
  const TipsPage({super.key});

  @override
  State<TipsPage> createState() => _TipsPageState();
}

class _TipsPageState extends State<TipsPage> {
  final Map<String, List<String>> categorizedTips = {
    "Daily": [
      "Brush your teeth twice a day.",
      "Use dental floss regularly.",
      "🧵 Use dental floss regularly",
      "🚭 Don’t smoke",
    ],
    "Nutrition": ["Avoid too much sugar.", "Drink plenty of water."],
    "Kids": [
      "Supervise children while brushing.",
      "Use fluoride toothpaste for kids.",
    ],
  };

  void _showAddTipDialog(String category) {
    final tipController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(
            "Add Tip to $category",
            style: TextStyle(fontSize: 18.sp),
          ),
          content: TextField(
            controller: tipController,
            decoration: InputDecoration(
              labelText: "Tip",
              labelStyle: TextStyle(fontSize: 14.sp),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel", style: TextStyle(fontSize: 14.sp)),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  categorizedTips[category]!.add(tipController.text);
                });
                Navigator.pop(context);
              },
              child: Text("Save", style: TextStyle(fontSize: 14.sp)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.r)),
        ),
        title: Text(
          'Tips',
          style: GoogleFonts.dancingScript(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),

      body: ListView(
        padding: EdgeInsets.all(16.w),
        children: categorizedTips.entries.map((entry) {
          final category = entry.key;
          final tips = entry.value;

          return ExpansionTile(
            title: Text(
              category,
              style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            ),
            children: tips.map((tip) {
              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.all(12.w),
                  leading: Icon(
                    Icons.lightbulb_outline,
                    color: Colors.orange,
                    size: 22.sp,
                  ),
                  title: Text(tip, style: TextStyle(fontSize: 14.sp)),
                ),
              );
            }).toList(),
          );
        }).toList(),
      ),

      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16.w),
        child: SizedBox(
          height: 50.h,
          child: ElevatedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) {
                  String selectedCategory = categorizedTips.keys.first;

                  return AlertDialog(
                    title: Text(
                      "Choose Category",
                      style: TextStyle(fontSize: 18.sp),
                    ),
                    content: DropdownButtonFormField<String>(
                      initialValue: selectedCategory,
                      items: categorizedTips.keys.map((cat) {
                        return DropdownMenuItem(
                          value: cat,
                          child: Text(cat, style: TextStyle(fontSize: 14.sp)),
                        );
                      }).toList(),
                      onChanged: (value) {
                        selectedCategory = value!;
                      },
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: Text(
                          "Cancel",
                          style: TextStyle(fontSize: 14.sp),
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          _showAddTipDialog(selectedCategory);
                        },
                        child: Text("Next", style: TextStyle(fontSize: 14.sp)),
                      ),
                    ],
                  );
                },
              );
            },
            icon: Icon(Icons.add, size: 20.sp),
            label: Text('Add Tip', style: TextStyle(fontSize: 16.sp)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
              elevation: 4,
            ),
          ),
        ),
      ),
    );
  }
}
