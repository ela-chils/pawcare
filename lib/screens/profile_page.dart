
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../services/auth_service.dart';
import 'welcome_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final AuthService authService = AuthService();

  String userName = 'Pengguna';
  String userEmail = '';

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  // MEMUAT DATA PROFIL
  Future<void> loadProfile() async {
    final name = await authService.getUserName();
    final email = await authService.getUserEmail();

    if (!mounted) return;

    setState(() {
      userName = name ?? 'Pengguna';
      userEmail = email ?? '';
    });
  }

  // PESAN NOTIFIKASI
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // EDIT NAMA
  Future<void> editProfile() async {
    final controller = TextEditingController(text: userName);

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          title: const Text(
            'Edit Nama Profil',
            style: TextStyle(
              color: AppColors.darkBrown,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              labelText: 'Nama Lengkap',
              prefixIcon: const Icon(Icons.person_outline),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
              ),
              onPressed: () {
                if (controller.text.trim().isEmpty) return;

                Navigator.pop(
                  dialogContext,
                  controller.text.trim(),
                );
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );

    controller.dispose();

    if (result == null || result.isEmpty) return;

    await authService.updateUserName(result);

    if (!mounted) return;

    setState(() {
      userName = result;
    });

    showMessage('Nama profil berhasil diperbarui!');
  }

  // UBAH PASSWORD
  Future<void> changePassword() async {
    final oldController = TextEditingController();
    final newController = TextEditingController();
    final confirmController = TextEditingController();

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          title: const Text(
            'Ubah Password',
            style: TextStyle(
              color: AppColors.darkBrown,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: oldController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password Lama',
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: newController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Password Baru',
                    prefixIcon: Icon(Icons.lock),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: confirmController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Konfirmasi Password Baru',
                    prefixIcon: Icon(Icons.lock_reset),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
              ),
              onPressed: () {
                if (oldController.text.isEmpty ||
                    newController.text.isEmpty ||
                    confirmController.text.isEmpty) {
                  return;
                }

                if (newController.text.length < 6) {
                  return;
                }

                if (newController.text != confirmController.text) {
                  return;
                }

                Navigator.pop(dialogContext, true);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );

    if (result != true) {
      oldController.dispose();
      newController.dispose();
      confirmController.dispose();
      return;
    }

    if (newController.text.length < 6) {
      showMessage('Password minimal 6 karakter.');
    } else if (newController.text != confirmController.text) {
      showMessage('Konfirmasi password tidak cocok.');
    } else {
      final success = await authService.changePassword(
        oldPassword: oldController.text,
        newPassword: newController.text,
      );

      if (!mounted) return;

      if (success) {
        showMessage('Password berhasil diubah!');
      } else {
        showMessage('Password lama yang kamu masukkan salah.');
      }
    }

    oldController.dispose();
    newController.dispose();
    confirmController.dispose();
  }

  // LOGOUT
  Future<void> logout() async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.background,
          title: const Text('Logout'),
          content: const Text(
            'Apakah kamu yakin ingin keluar dari akun PawCare?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Logout'),
            ),
          ],
        );
      },
    );

    if (confirmation != true) return;

    await authService.logout();

    if (!mounted) return;

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const WelcomePage(),
      ),
      (route) => false,
    );
  }

  // KARTU MENU PROFIL
  Widget profileMenu({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return Card(
      color: AppColors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: const BorderSide(color: AppColors.softCream),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
        ),
        leading: Container(
          padding: const EdgeInsets.all(11),
          decoration: BoxDecoration(
            color: AppColors.softCream,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            color: iconColor ?? AppColors.primary,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 11,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: AppColors.primary,
        ),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          'Profil Saya',
          style: TextStyle(
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(
          color: AppColors.darkBrown,
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 15),

              // FOTO PROFIL
              const CircleAvatar(
                radius: 52,
                backgroundColor: AppColors.softCream,
                child: Icon(
                  Icons.person,
                  size: 58,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                userName,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                userEmail,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.text,
                ),
              ),

              const SizedBox(height: 30),

              // INFORMASI AKUN
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Pengaturan Akun',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              profileMenu(
                icon: Icons.person_outline,
                title: 'Edit Profil',
                subtitle: 'Ubah nama pengguna',
                onTap: editProfile,
              ),

              const SizedBox(height: 10),

              profileMenu(
                icon: Icons.lock_outline,
                title: 'Ubah Password',
                subtitle: 'Perbarui password akunmu',
                onTap: changePassword,
              ),

              const SizedBox(height: 28),

              // INFORMASI APLIKASI
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Tentang',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),
              ),

              const SizedBox(height: 12),

              profileMenu(
                icon: Icons.pets,
                title: 'PawCare',
                subtitle: 'All-in-One Pet Care Application',
                onTap: () {
                  showMessage('Terima kasih telah menggunakan PawCare!');
                },
              ),

              const SizedBox(height: 28),

              // TOMBOL LOGOUT
              SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: logout,
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.redAccent,
                    side: const BorderSide(
                      color: Colors.redAccent,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const Text(
                'PawCare © 2026',
                style: TextStyle(
                  fontSize: 11,
                  color: AppColors.text,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
