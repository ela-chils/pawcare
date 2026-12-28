
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/pet_model.dart';
import '../models/health_record_model.dart';

class PetHealthService {
  static const String _petsKey = 'pawcare_pets';
  static const String _recordsKey = 'pawcare_health_records';

  // =========================
  // DATA HEWAN
  // =========================

  // Menambahkan hewan
  static Future<void> addPet(PetModel pet) async {
    final prefs = await SharedPreferences.getInstance();

    final pets = await getPets();

    pets.add(pet);

    final data = pets.map((pet) => jsonEncode(pet.toMap())).toList();

    await prefs.setStringList(_petsKey, data);
  }

  // Mengambil semua hewan
  static Future<List<PetModel>> getPets() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getStringList(_petsKey) ?? [];

    return data.map((item) {
      return PetModel.fromMap(
        Map<String, dynamic>.from(jsonDecode(item)),
      );
    }).toList();
  }

  // Mengedit data hewan
  static Future<void> updatePet(PetModel updatedPet) async {
    final prefs = await SharedPreferences.getInstance();

    final pets = await getPets();

    final index = pets.indexWhere(
      (pet) => pet.id == updatedPet.id,
    );

    if (index != -1) {
      pets[index] = updatedPet;
    }

    final data = pets.map((pet) => jsonEncode(pet.toMap())).toList();

    await prefs.setStringList(_petsKey, data);
  }

  // Menghapus hewan dan seluruh catatannya
  static Future<void> deletePet(String petId) async {
    final prefs = await SharedPreferences.getInstance();

    final pets = await getPets();

    pets.removeWhere((pet) => pet.id == petId);

    final petData = pets.map((pet) => jsonEncode(pet.toMap())).toList();

    await prefs.setStringList(_petsKey, petData);

    final records = await getAllRecords();

    records.removeWhere((record) => record.petId == petId);

    final recordData =
        records.map((record) => jsonEncode(record.toMap())).toList();

    await prefs.setStringList(_recordsKey, recordData);
  }

  // =========================
  // CATATAN KESEHATAN
  // =========================

  // Menambahkan catatan kesehatan
  static Future<void> addRecord(HealthRecordModel record) async {
    final prefs = await SharedPreferences.getInstance();

    final records = await getAllRecords();

    records.add(record);

    final data =
        records.map((record) => jsonEncode(record.toMap())).toList();

    await prefs.setStringList(_recordsKey, data);
  }

  // Mengambil seluruh catatan
  static Future<List<HealthRecordModel>> getAllRecords() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getStringList(_recordsKey) ?? [];

    return data.map((item) {
      return HealthRecordModel.fromMap(
        Map<String, dynamic>.from(jsonDecode(item)),
      );
    }).toList();
  }

  // Mengambil catatan berdasarkan ID hewan
  static Future<List<HealthRecordModel>> getRecordsByPet(
    String petId,
  ) async {
    final records = await getAllRecords();

    return records
        .where((record) => record.petId == petId)
        .toList();
  }

  // Mengedit catatan kesehatan
  static Future<void> updateRecord(
    HealthRecordModel updatedRecord,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    final records = await getAllRecords();

    final index = records.indexWhere(
      (record) => record.id == updatedRecord.id,
    );

    if (index != -1) {
      records[index] = updatedRecord;
    }

    final data =
        records.map((record) => jsonEncode(record.toMap())).toList();

    await prefs.setStringList(_recordsKey, data);
  }

  // Menghapus catatan kesehatan
  static Future<void> deleteRecord(String recordId) async {
    final prefs = await SharedPreferences.getInstance();

    final records = await getAllRecords();

    records.removeWhere((record) => record.id == recordId);

    final data =
        records.map((record) => jsonEncode(record.toMap())).toList();

    await prefs.setStringList(_recordsKey, data);
  }
}