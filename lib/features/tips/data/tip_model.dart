class Tip {
  final String title;
  final String description;

  Tip({required this.title, required this.description});

  factory Tip.fromMap(Map<String, dynamic> map) {
    return Tip(title: map['title'], description: map['description']);
  }

  Map<String, dynamic> toMap() {
    return {'title': title, 'description': description};
  }
}
