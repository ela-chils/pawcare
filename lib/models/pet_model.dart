
class PetModel {
  final String id;
  final String name;
  final String type;
  final String breed;
  final int age;
  final String gender;
  final String? notes;

  PetModel({
    required this.id,
    required this.name,
    required this.type,
    required this.breed,
    required this.age,
    required this.gender,
    this.notes,
  });

  // Mengubah objek menjadi Map agar bisa disimpan
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'type': type,
      'breed': breed,
      'age': age,
      'gender': gender,
      'notes': notes,
    };
  }

  // Mengubah Map menjadi objek PetModel
  factory PetModel.fromMap(Map<String, dynamic> map) {
    return PetModel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      type: map['type'] ?? '',
      breed: map['breed'] ?? '',
      age: map['age'] ?? 0,
      gender: map['gender'] ?? '',
      notes: map['notes'],
    );
  }
}
