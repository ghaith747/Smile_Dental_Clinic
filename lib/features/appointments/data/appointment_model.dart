class Appointment {
  final String id;
  final String patientName;
  final DateTime dateTime;
  final String treatment;

  Appointment({
    required this.id,
    required this.patientName,
    required this.dateTime,
    required this.treatment,
  });

  // factory لتحويل من Map إلى Object
  factory Appointment.fromMap(Map<String, dynamic> map) {
    return Appointment(
      id: map['id'],
      patientName: map['patientName'],
      dateTime: DateTime.parse(map['dateTime']),
      treatment: map['treatment'],
    );
  }

  // تحويل من Object إلى Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'patientName': patientName,
      'dateTime': dateTime.toIso8601String(),
      'treatment': treatment,
    };
  }
}
