import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smile_dental_clinic/theme/app_colors.dart';
import 'package:smile_dental_clinic/features/appointments/data/appointment_model.dart';

class AppointmentsPage extends StatefulWidget {
  const AppointmentsPage({super.key});

  @override
  State<AppointmentsPage> createState() => _AppointmentsPageState();
}

class _AppointmentsPageState extends State<AppointmentsPage> {
  List<Appointment> appointments = [];

  void _showAddAppointmentDialog() {
    final patientController = TextEditingController();
    String treatmentType = "Cleaning";
    DateTime? selectedTime;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text(
                "Add Appointment",
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              content: SingleChildScrollView(
                child: Column(
                  children: [
                    TextField(
                      controller: patientController,
                      decoration: InputDecoration(
                        labelText: "Patient Name",
                        labelStyle: TextStyle(fontSize: 14.sp),
                      ),
                    ),
                    SizedBox(height: 10.h),
                    ElevatedButton(
                      onPressed: () async {
                        final pickedDate = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime(2020),
                          lastDate: DateTime(2030),
                        );
                        if (pickedDate != null) {
                          setDialogState(() {
                            selectedTime = pickedDate;
                          });
                        }
                      },
                      child: const Text("Select Date"),
                    ),
                    if (selectedTime != null)
                      Padding(
                        padding: EdgeInsets.only(top: 8.h),
                        child: Text("Selected: ${selectedTime!.toLocal()}"),
                      ),
                    SizedBox(height: 10.h),
                    DropdownButtonFormField<String>(
                      initialValue: treatmentType,
                      items: [
                        DropdownMenuItem(
                          value: "Cleaning",
                          child: Text(
                            "Cleaning",
                            style: TextStyle(fontSize: 14.sp),
                          ),
                        ),
                        DropdownMenuItem(
                          value: "Filling",
                          child: Text(
                            "Filling",
                            style: TextStyle(fontSize: 14.sp),
                          ),
                        ),
                        DropdownMenuItem(
                          value: "Orthodontic",
                          child: Text(
                            "Orthodontic",
                            style: TextStyle(fontSize: 14.sp),
                          ),
                        ),
                      ],
                      onChanged: (value) {
                        setDialogState(() {
                          treatmentType = value!;
                        });
                      },
                      decoration: InputDecoration(
                        labelText: "Treatment Type",
                        labelStyle: TextStyle(fontSize: 14.sp),
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text("Cancel", style: TextStyle(fontSize: 14.sp)),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (selectedTime == null) return;
                    setState(() {
                      appointments.add(
                        Appointment(
                          id: DateTime.now().millisecondsSinceEpoch.toString(),
                          patientName: patientController.text,
                          dateTime: selectedTime!,
                          treatment: treatmentType,
                        ),
                      );
                    });
                    Navigator.pop(context);
                  },
                  child: Text("Save", style: TextStyle(fontSize: 14.sp)),
                ),
              ],
            );
          },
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
          'Appointments',
          style: GoogleFonts.dancingScript(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.primary,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.w),
        itemCount: appointments.length,
        itemBuilder: (context, index) {
          final appointment = appointments[index];
          return Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            elevation: 3,
            child: ListTile(
              contentPadding: EdgeInsets.all(12.w),
              title: Text(
                appointment.patientName,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'Date: ${appointment.dateTime}\nTreatment: ${appointment.treatment}',
                style: TextStyle(fontSize: 14.sp),
              ),
              trailing: Icon(Icons.calendar_today, size: 22.sp),
            ),
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16.w),
        child: SizedBox(
          height: 50.h,
          child: ElevatedButton.icon(
            onPressed: _showAddAppointmentDialog,
            icon: Icon(Icons.add, size: 20.sp),
            label: Text('Add Appointment', style: TextStyle(fontSize: 16.sp)),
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
