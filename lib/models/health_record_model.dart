
class HealthRecordModel {
  final String id;
  final String petId;
  final String title;
  final String category;
  final String date;
  final String description;
  final String? nextDate;

  HealthRecordModel({
    required this.id,
    required this.petId,
    required this.title,
    required this.category,
    required this.date,
    required this.description,
    this.nextDate,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'petId': petId,
      'title': title,
      'category': category,
      'date': date,
      'description': description,
      'nextDate': nextDate,
    };
  }

  factory HealthRecordModel.fromMap(Map<String, dynamic> map) {
    return HealthRecordModel(
      id: map['id'] ?? '',
      petId: map['petId'] ?? '',
      title: map['title'] ?? '',
      category: map['category'] ?? '',
      date: map['date'] ?? '',
      description: map['description'] ?? '',
      nextDate: map['nextDate'],
    );
  }
}
