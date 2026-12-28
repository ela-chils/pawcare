
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../services/auth_service.dart';
import 'welcome_page.dart';
import 'pet_shop_page.dart';
import 'grooming_page.dart';
import 'booking_history_page.dart';
import 'pet_health_page.dart';
import 'consultation_page.dart';
import 'profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final AuthService authService = AuthService();

  String userName = 'Pengguna';
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    loadUserName();
  }

  Future<void> loadUserName() async {
    final name = await authService.getUserName();

    if (!mounted) return;

    setState(() {
      userName = name ?? 'Pengguna';
    });
  }

  Future<void> logout() async {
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

  void showComingSoon(String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature segera hadir di PawCare!'),
      ),
    );
  }

  // NAVIGASI PET SHOP
  void openPetShop() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PetShopPage(),
      ),
    );
  }

  // NAVIGASI GROOMING
  void openGrooming() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GroomingPage(),
      ),
    );
  }

  // NAVIGASI RIWAYAT BOOKING
  void openBookingHistory() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const BookingHistoryPage(),
      ),
    );
  }

  // NAVIGASI PET HEALTH
  void openPetHealth() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const PetHealthPage(),
      ),
    );
  }

  // NAVIGASI KONSULTASI
  void openConsultation() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ConsultationPage(),
      ),
    );
  }

  // NAVIGASI PROFIL
  void openProfile() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ProfilePage(),
      ),
    );

    if (!mounted) return;

    loadUserName();
  }

  // BOTTOM NAVIGATION
  void onNavigationTap(int index) {
    setState(() {
      selectedIndex = index;
    });

    switch (index) {
      case 0:
        break;
      case 1:
        openPetShop();
        break;
      case 2:
        openBookingHistory();
        break;
      case 3:
        openProfile();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Row(
          children: [
            Icon(
              Icons.pets,
              color: AppColors.primary,
              size: 28,
            ),
            SizedBox(width: 8),
            Text(
              'PawCare',
              style: TextStyle(
                color: AppColors.darkBrown,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => showComingSoon('Notifikasi'),
            icon: const Icon(
              Icons.notifications_none,
              color: AppColors.darkBrown,
            ),
          ),
          IconButton(
            onPressed: logout,
            icon: const Icon(
              Icons.logout,
              color: AppColors.darkBrown,
            ),
            tooltip: 'Logout',
          ),
          const SizedBox(width: 8),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Halo, $userName! 👋',
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Sudahkah kamu merawat hewan kesayanganmu hari ini?',
                style: TextStyle(
                  fontSize: 13,
                  color: Color(0xFF8B7765),
                ),
              ),
              const SizedBox(height: 22),

              // BANNER PROMO
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Sayangi Hewanmu!',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Semua kebutuhan hewan kesayangan '
                            'ada di PawCare.',
                            style: TextStyle(
                              color: AppColors.white,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 15),
                          ElevatedButton(
                            onPressed: openPetShop,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.white,
                              foregroundColor: AppColors.primary,
                            ),
                            child: const Text('Jelajahi'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.pets,
                      color: AppColors.white,
                      size: 75,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // LAYANAN
              const Text(
                'Layanan Kami',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),
              const SizedBox(height: 15),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.35,
                children: [
                  _ServiceCard(
                    icon: Icons.shopping_bag_outlined,
                    title: 'Pet Shop',
                    description: 'Makanan dan perlengkapan',
                    onTap: openPetShop,
                  ),
                  _ServiceCard(
                    icon: Icons.content_cut,
                    title: 'Grooming',
                    description: 'Perawatan hewan',
                    onTap: openGrooming,
                  ),
                  _ServiceCard(
                    icon: Icons.health_and_safety_outlined,
                    title: 'Pet Health',
                    description: 'Catatan kesehatan',
                    onTap: openPetHealth,
                  ),
                  _ServiceCard(
                    icon: Icons.medical_services_outlined,
                    title: 'Konsultasi',
                    description: 'Konsultasi dokter',
                    onTap: openConsultation,
                  ),
                ],
              ),

              const SizedBox(height: 18),

              // RIWAYAT BOOKING
              Material(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  onTap: openBookingHistory,
                  borderRadius: BorderRadius.circular(16),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: AppColors.softCream,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: AppColors.softCream,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.calendar_month,
                            color: AppColors.primary,
                            size: 28,
                          ),
                        ),
                        const SizedBox(width: 14),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Riwayat Booking',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 15,
                                  color: AppColors.darkBrown,
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'Lihat jadwal grooming hewanmu',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: AppColors.text,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios,
                          size: 16,
                          color: AppColors.primary,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // PRODUK POPULER
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Produk Populer',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBrown,
                    ),
                  ),
                  TextButton(
                    onPressed: openPetShop,
                    child: const Text(
                      'Lihat Semua',
                      style: TextStyle(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),

              SizedBox(
                height: 175,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: const [
                    _ProductCard(
                      icon: Icons.pets,
                      name: 'Makanan Kucing',
                      price: 'Rp45.000',
                    ),
                    _ProductCard(
                      icon: Icons.toys_outlined,
                      name: 'Mainan Hewan',
                      price: 'Rp25.000',
                    ),
                    _ProductCard(
                      icon: Icons.set_meal_outlined,
                      name: 'Makanan Anjing',
                      price: 'Rp55.000',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: onNavigationTap,
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: const Color(0xFFB5A89B),
        selectedFontSize: 12,
        unselectedFontSize: 11,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: 'Pet Shop',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: 'Booking',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// KARTU LAYANAN
class _ServiceCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  const _ServiceCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.softCream),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 30,
                color: AppColors.primary,
              ),
              const SizedBox(height: 9),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 10,
                  color: Color(0xFF8B7765),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// KARTU PRODUK
class _ProductCard extends StatelessWidget {
  final IconData icon;
  final String name;
  final String price;

  const _ProductCard({
    required this.icon,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 145,
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.softCream),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Center(
              child: Icon(
                icon,
                size: 48,
                color: AppColors.lightBrown,
              ),
            ),
          ),
          Text(
            name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: AppColors.darkBrown,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            price,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.primary,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
