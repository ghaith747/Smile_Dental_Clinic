import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:smile_dental_clinic/theme/app_colors.dart';
import 'package:smile_dental_clinic/features/patients/data/patient_model.dart';

class PatientsPage extends StatefulWidget {
  const PatientsPage({super.key});

  @override
  State<PatientsPage> createState() => _PatientsPageState();
}

class _PatientsPageState extends State<PatientsPage> {
  final List<Patient> patients = [];

  void _showAddPatientDialog() {
    final nameController = TextEditingController();
    final ageController = TextEditingController();
    final idController = TextEditingController();
    final phoneController = TextEditingController();
    final notesController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text("Add Patient", style: TextStyle(fontSize: 18.sp)),
          content: SingleChildScrollView(
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Name"),
                ),
                SizedBox(height: 10.h),
                TextField(
                  controller: ageController,
                  decoration: const InputDecoration(labelText: "Age"),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 10.h),
                TextField(
                  controller: idController,
                  decoration: const InputDecoration(labelText: "ID"),
                ),
                SizedBox(height: 10.h),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: "Phone"),
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 10.h),
                TextField(
                  controller: notesController,
                  decoration: const InputDecoration(labelText: "Notes"),
                  maxLines: 2,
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
                setState(() {
                  patients.add(
                    Patient(
                      id: idController.text,
                      name: nameController.text,
                      age: int.tryParse(ageController.text) ?? 0,
                      phone: phoneController.text,
                      notes: notesController.text,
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(10.r)),
        ),
        title: Text(
          'Patients',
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
        itemCount: patients.length,
        itemBuilder: (context, index) {
          return PatientTile(patient: patients[index]);
        },
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.all(16.w),
        child: SizedBox(
          height: 50.h,
          child: ElevatedButton.icon(
            onPressed: _showAddPatientDialog,
            icon: Icon(Icons.add, size: 20.sp),
            label: Text('Add Patient', style: TextStyle(fontSize: 16.sp)),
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

class PatientTile extends StatelessWidget {
  final Patient patient;

  const PatientTile({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
      child: ListTile(
        contentPadding: EdgeInsets.all(12.w),
        title: Text(
          patient.name,
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          'Age: ${patient.age}\nID: ${patient.id}',
          style: TextStyle(fontSize: 14.sp),
        ),
        trailing: Icon(Icons.arrow_forward_ios, size: 16.sp),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PatientDetailsPage(patient: patient),
            ),
          );
        },
      ),
    );
  }
}

class PatientDetailsPage extends StatelessWidget {
  final Patient patient;

  const PatientDetailsPage({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Patient Details',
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Name: ${patient.name}",
                  style: TextStyle(
                    fontSize: 20.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  "Age: ${patient.age}",
                  style: TextStyle(fontSize: 18.sp, color: Colors.black54),
                ),
                SizedBox(height: 8.h),
                Text(
                  "ID: ${patient.id}",
                  style: TextStyle(fontSize: 18.sp, color: Colors.black54),
                ),
                SizedBox(height: 8.h),
                Text(
                  "Phone: ${patient.phone}",
                  style: TextStyle(fontSize: 18.sp, color: Colors.black54),
                ),
                SizedBox(height: 16.h),
                Text(
                  "Notes: ${patient.notes}",
                  style: TextStyle(fontSize: 16.sp, color: Colors.black87),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
