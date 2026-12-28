
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class NotificationService {
  static const String _key = 'pawcare_notifications';

  // Mengambil semua notifikasi
  Future<List<Map<String, dynamic>>> getNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);

    if (data == null || data.isEmpty) {
      return [];
    }

    final List decoded = jsonDecode(data);

    return decoded
        .map((item) => Map<String, dynamic>.from(item))
        .toList();
  }

  // Menambahkan notifikasi baru
  Future<void> addNotification({
    required String title,
    required String message,
    String type = 'info',
  }) async {
    final notifications = await getNotifications();

    notifications.insert(0, {
      'id': DateTime.now().microsecondsSinceEpoch.toString(),
      'title': title,
      'message': message,
      'type': type,
      'date': DateTime.now().toIso8601String(),
      'isRead': false,
    });

    await _save(notifications);
  }

  // Menandai notifikasi sudah dibaca
  Future<void> markAsRead(String id) async {
    final notifications = await getNotifications();

    for (final item in notifications) {
      if (item['id'] == id) {
        item['isRead'] = true;
        break;
      }
    }

    await _save(notifications);
  }

  // Menghapus satu notifikasi
  Future<void> deleteNotification(String id) async {
    final notifications = await getNotifications();

    notifications.removeWhere((item) => item['id'] == id);

    await _save(notifications);
  }

  // Menghapus semua notifikasi
  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  // Menyimpan data notifikasi
  Future<void> _save(
    List<Map<String, dynamic>> notifications,
  ) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString(
      _key,
      jsonEncode(notifications),
    );
  }
}
