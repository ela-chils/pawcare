
import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/consultation_model.dart';
import 'notification_service.dart';

class ConsultationService {
  static const String _consultationKey = 'pawcare_consultations';

  Future<List<ConsultationModel>> getConsultations() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_consultationKey);

    if (data == null || data.isEmpty) {
      return [];
    }

    final List<dynamic> decodedData = jsonDecode(data);

    return decodedData
        .map(
          (item) => ConsultationModel.fromMap(
            Map<String, dynamic>.from(item),
          ),
        )
        .toList();
  }

  Future<void> addConsultation(
    ConsultationModel consultation,
  ) async {
    final consultations = await getConsultations();

    consultations.add(consultation);

    await _saveConsultations(consultations);

    // Membuat notifikasi otomatis
    await NotificationService().addNotification(
      title: 'Permintaan Konsultasi Berhasil',
      message:
          'Permintaan konsultasi dengan ${consultation.doctorName} '
          'untuk ${consultation.petName} berhasil dikirim. '
          'Jadwal: ${consultation.consultationDate} '
          'pukul ${consultation.consultationTime}. '
          'Status: ${consultation.status}.',
      type: 'consultation',
    );
  }

  Future<void> updateConsultation(
    ConsultationModel updatedConsultation,
  ) async {
    final consultations = await getConsultations();

    final index = consultations.indexWhere(
      (item) => item.id == updatedConsultation.id,
    );

    if (index == -1) return;

    consultations[index] = updatedConsultation;

    await _saveConsultations(consultations);
  }

  Future<void> deleteConsultation(String id) async {
    final consultations = await getConsultations();

    consultations.removeWhere((item) => item.id == id);

    await _saveConsultations(consultations);
  }

  Future<void> _saveConsultations(
    List<ConsultationModel> consultations,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    final encodedData = jsonEncode(
      consultations.map((item) => item.toMap()).toList(),
    );

    await prefs.setString(_consultationKey, encodedData);
  }
}
