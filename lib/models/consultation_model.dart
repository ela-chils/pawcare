
class ConsultationModel {
  final String id;
  final String petId;
  final String petName;
  final String doctorName;
  final String doctorSpecialty;
  final String consultationDate;
  final String consultationTime;
  final String complaint;
  final String status;
  final String createdAt;

  ConsultationModel({
    required this.id,
    required this.petId,
    required this.petName,
    required this.doctorName,
    required this.doctorSpecialty,
    required this.consultationDate,
    required this.consultationTime,
    required this.complaint,
    this.status = 'Menunggu',
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'petId': petId,
      'petName': petName,
      'doctorName': doctorName,
      'doctorSpecialty': doctorSpecialty,
      'consultationDate': consultationDate,
      'consultationTime': consultationTime,
      'complaint': complaint,
      'status': status,
      'createdAt': createdAt,
    };
  }

  factory ConsultationModel.fromMap(Map<String, dynamic> map) {
    return ConsultationModel(
      id: map['id'] ?? '',
      petId: map['petId'] ?? '',
      petName: map['petName'] ?? '',
      doctorName: map['doctorName'] ?? '',
      doctorSpecialty: map['doctorSpecialty'] ?? '',
      consultationDate: map['consultationDate'] ?? '',
      consultationTime: map['consultationTime'] ?? '',
      complaint: map['complaint'] ?? '',
      status: map['status'] ?? 'Menunggu',
      createdAt: map['createdAt'] ?? '',
    );
  }
}
