
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import 'booking_grooming_page.dart';

class GroomingPage extends StatelessWidget {
  const GroomingPage({super.key});

  final List<Map<String, dynamic>> services = const [
    {
      'name': 'Basic Grooming',
      'description': 'Mandi, pengeringan, dan pembersihan telinga.',
      'price': 'Rp50.000',
      'icon': Icons.bathtub,
    },
    {
      'name': 'Full Grooming',
      'description': 'Mandi, potong bulu, kuku, dan pembersihan telinga.',
      'price': 'Rp85.000',
      'icon': Icons.content_cut,
    },
    {
      'name': 'Spa Treatment',
      'description': 'Perawatan khusus agar hewan lebih bersih dan wangi.',
      'price': 'Rp120.000',
      'icon': Icons.spa,
    },
    {
      'name': 'Haircut',
      'description': 'Layanan potong bulu sesuai kebutuhan hewan.',
      'price': 'Rp65.000',
      'icon': Icons.pets,
    },
  ];

  void openBooking(
  BuildContext context,
  Map<String, dynamic> service,
) {
  debugPrint('LAYANAN DIKLIK: ${service['name']}');

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('${service['name']} berhasil diklik!'),
    ),
  );

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => BookingGroomingPage(
        serviceName: service['name'] as String,
        servicePrice: service['price'] as String,
      ),
    ),
  );
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pet Grooming',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.softCream,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.pets,
                    size: 45,
                    color: AppColors.primary,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Sayangi dan Rawat Hewan Kesayanganmu!',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBrown,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Berikan perawatan terbaik agar hewanmu tetap sehat, bersih, dan nyaman.',
                    style: TextStyle(color: AppColors.darkBrown),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              'Layanan Grooming',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),

            const SizedBox(height: 5),

            const Text(
              'Pilih perawatan terbaik untuk hewan kesayanganmu.',
              style: TextStyle(color: AppColors.text),
            ),

            const SizedBox(height: 15),

            ...services.map((service) {
              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => openBooking(context, service),
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(bottom: 15),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.brown.withValues(alpha: 0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          color: AppColors.softCream,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Icon(
                          service['icon'] as IconData,
                          size: 30,
                          color: AppColors.primary,
                        ),
                      ),

                      const SizedBox(width: 14),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              service['name'] as String,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: AppColors.darkBrown,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              service['description'] as String,
                              style: const TextStyle(
                                fontSize: 12,
                                color: AppColors.text,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              service['price'] as String,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                                fontSize: 15,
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
              );
            }),
          ],
        ),
      ),
    );
  }
}
