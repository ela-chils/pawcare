
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _nameKey = 'user_name';
  static const String _emailKey = 'user_email';
  static const String _passwordKey = 'user_password';
  static const String _loginKey = 'is_logged_in';

  // MENDAFTARKAN AKUN BARU
  Future<bool> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final savedEmail = prefs.getString(_emailKey);

    if (savedEmail == email) {
      return false;
    }

    await prefs.setString(_nameKey, name);
    await prefs.setString(_emailKey, email);
    await prefs.setString(_passwordKey, password);

    return true;
  }

  // LOGIN
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final savedEmail = prefs.getString(_emailKey);
    final savedPassword = prefs.getString(_passwordKey);

    if (email == savedEmail && password == savedPassword) {
      await prefs.setBool(_loginKey, true);
      return true;
    }

    return false;
  }

  // MENGAMBIL NAMA PENGGUNA
  Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_nameKey);
  }

  // MENGAMBIL EMAIL PENGGUNA
  Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_emailKey);
  }

  // MENGUBAH NAMA PROFIL
  Future<void> updateUserName(String newName) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_nameKey, newName);
  }

  // MENGUBAH PASSWORD
  Future<bool> changePassword({
    required String oldPassword,
    required String newPassword,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final savedPassword = prefs.getString(_passwordKey);

    if (savedPassword != oldPassword) {
      return false;
    }

    await prefs.setString(_passwordKey, newPassword);
    return true;
  }

  // MENGECEK STATUS LOGIN
  Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loginKey) ?? false;
  }

  // LOGOUT
  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loginKey, false);
  }
}
