
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'notification_service.dart';

class BookingService {
  static const String _bookingKey = 'grooming_bookings';

  // Menyimpan booking baru
  static Future<void> addBooking({
    required String petName,
    required String petType,
    required String serviceName,
    required String servicePrice,
    required String date,
    required String time,
    String notes = '',
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> savedBookings =
        prefs.getStringList(_bookingKey) ?? [];

    final booking = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'petName': petName,
      'petType': petType,
      'serviceName': serviceName,
      'servicePrice': servicePrice,
      'date': date,
      'time': time,
      'notes': notes,
      'status': 'Menunggu',
    };

    savedBookings.add(jsonEncode(booking));

    await prefs.setStringList(_bookingKey, savedBookings);

    // Membuat notifikasi otomatis
    await NotificationService().addNotification(
      title: 'Booking Grooming Berhasil',
      message:
          'Booking $serviceName untuk $petName berhasil dibuat. '
          'Jadwal: $date pukul $time. Status: Menunggu.',
      type: 'booking',
    );
  }

  // Mengambil semua riwayat booking
  static Future<List<Map<String, dynamic>>> getBookings() async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> savedBookings =
        prefs.getStringList(_bookingKey) ?? [];

    return savedBookings.map((booking) {
      return Map<String, dynamic>.from(jsonDecode(booking));
    }).toList();
  }

  // Menghapus riwayat booking
  static Future<void> deleteBooking(String id) async {
    final prefs = await SharedPreferences.getInstance();

    final List<String> savedBookings =
        prefs.getStringList(_bookingKey) ?? [];

    savedBookings.removeWhere((booking) {
      final data = jsonDecode(booking);
      return data['id'] == id;
    });

    await prefs.setStringList(_bookingKey, savedBookings);
  }
}
