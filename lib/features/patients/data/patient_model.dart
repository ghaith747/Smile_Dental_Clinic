class Patient {
  final String id;
  final String name;
  final int age;
  final String phone;
  final String notes;
  Patient({
    required this.id,
    required this.name,
    required this.age,
    required this.phone,
    required this.notes,
  });
  factory Patient.fromMap(Map<String, dynamic> map) {
    return Patient(
      id: map['id'],
      name: map['name'],
      age: map['age'],
      phone: map['phone'],
      notes: map['notes'],
    );
  }
  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'age': age, 'phone': phone, 'notes': notes};
  }
}
