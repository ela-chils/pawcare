
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import 'consultation_form_page.dart';
import 'consultation_history_page.dart';

class ConsultationPage extends StatelessWidget {
  const ConsultationPage({super.key});

  final List<Map<String, dynamic>> doctors = const [
    {
      'name': 'Drh. Amanda Putri',
      'specialty': 'Dokter Hewan Umum',
      'experience': '5 tahun pengalaman',
      'rating': '4.9',
      'initial': 'A',
      'color': 0xFFD9B99B,
    },
    {
      'name': 'Drh. Bima Pratama',
      'specialty': 'Spesialis Kucing',
      'experience': '7 tahun pengalaman',
      'rating': '4.8',
      'initial': 'B',
      'color': 0xFFC9D7BE,
    },
    {
      'name': 'Drh. Citra Maharani',
      'specialty': 'Kesehatan Anjing',
      'experience': '4 tahun pengalaman',
      'rating': '4.9',
      'initial': 'C',
      'color': 0xFFE8C7C7,
    },
    {
      'name': 'Drh. Dimas Saputra',
      'specialty': 'Nutrisi Hewan',
      'experience': '6 tahun pengalaman',
      'rating': '4.7',
      'initial': 'D',
      'color': 0xFFC9D4E5,
    },
  ];

  void openForm(BuildContext context, Map<String, dynamic> doctor) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ConsultationFormPage(doctor: doctor),
      ),
    );
  }

  void openHistory(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ConsultationHistoryPage(),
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
          'Konsultasi Hewan',
          style: TextStyle(
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () => openHistory(context),
            icon: const Icon(
              Icons.history,
              color: AppColors.primary,
            ),
            tooltip: 'Riwayat Konsultasi',
          ),
        ],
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
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Kesehatan si Kecil Prioritas Kami!',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkBrown,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Ajukan konsultasi dengan dokter hewan pilihanmu.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.text,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(
                    Icons.medical_services,
                    size: 48,
                    color: AppColors.primary,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Pilih Dokter Hewan',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),
                Text(
                  '${doctors.length} Dokter',
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            ...doctors.map((doctor) {
              return Container(
                margin: const EdgeInsets.only(bottom: 15),
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.brown.withOpacity(0.06),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Color(doctor['color']),
                          child: Text(
                            doctor['initial'],
                            style: const TextStyle(
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkBrown,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                doctor['name'],
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: AppColors.darkBrown,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                doctor['specialty'],
                                style: const TextStyle(
                                  color: AppColors.text,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                doctor['experience'],
                                style: const TextStyle(
                                  color: AppColors.text,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Colors.amber,
                              size: 17,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              doctor['rating'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.darkBrown,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => openForm(context, doctor),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text('Konsultasi Sekarang'),
                      ),
                    ),
                  ],
                ),
              );
            }),
            const SizedBox(height: 10),
            Center(
              child: TextButton.icon(
                onPressed: () => openHistory(context),
                icon: const Icon(
                  Icons.history,
                  color: AppColors.primary,
                ),
                label: const Text(
                  'Lihat Riwayat Konsultasi',
                  style: TextStyle(color: AppColors.primary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
