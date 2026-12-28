
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../models/pet_model.dart';
import '../services/pet_health_service.dart';
import 'add_pet_page.dart';
import 'pet_detail_page.dart';

class PetHealthPage extends StatefulWidget {
  const PetHealthPage({super.key});

  @override
  State<PetHealthPage> createState() => _PetHealthPageState();
}

class _PetHealthPageState extends State<PetHealthPage> {
  List<PetModel> pets = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadPets();
  }

  Future<void> loadPets() async {
    setState(() {
      isLoading = true;
    });

    try {
      final data = await PetHealthService.getPets();

      if (!mounted) return;

      setState(() {
        pets = data;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal memuat data hewan: $e'),
        ),
      );
    }
  }

  Future<void> openAddPetPage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AddPetPage(),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await loadPets();
    }
  }

  Future<void> openPetDetail(PetModel pet) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PetDetailPage(pet: pet),
      ),
    );

    if (!mounted) return;

    await loadPets();
  }

  IconData getPetIcon(String type) {
    switch (type.toLowerCase()) {
      case 'kucing':
        return Icons.pets;
      case 'anjing':
        return Icons.pets;
      default:
        return Icons.cruelty_free;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pet Health',
          style: TextStyle(
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.background,
        iconTheme: const IconThemeData(
          color: AppColors.darkBrown,
        ),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            )
          : RefreshIndicator(
              onRefresh: loadPets,
              color: AppColors.primary,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const Text(
                    'Kesehatan Hewan Peliharaan',
                    style: TextStyle(
                      fontSize: 21,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBrown,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Kelola profil dan riwayat kesehatan hewan kesayanganmu.',
                    style: TextStyle(
                      color: AppColors.text,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Tombol tambah hewan
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: openAddPetPage,
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah Hewan'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    'Daftar Hewan Peliharaan',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBrown,
                    ),
                  ),
                  const SizedBox(height: 12),

                  if (pets.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Column(
                        children: [
                          Icon(
                            Icons.pets,
                            size: 55,
                            color: AppColors.lightBrown,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Belum Ada Hewan',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: AppColors.darkBrown,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Tambahkan profil hewan peliharaanmu terlebih dahulu.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppColors.text,
                            ),
                          ),
                        ],
                      ),
                    )
                  else
                    ...pets.map(
                      (pet) => Card(
                        color: AppColors.white,
                        margin: const EdgeInsets.only(bottom: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(14),
                          leading: CircleAvatar(
                            radius: 28,
                            backgroundColor: AppColors.softCream,
                            child: Icon(
                              getPetIcon(pet.type),
                              color: AppColors.primary,
                              size: 30,
                            ),
                          ),
                          title: Text(
                            pet.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkBrown,
                            ),
                          ),
                          subtitle: Text(
                            '${pet.type} • ${pet.breed}\n'
                            'Umur: ${pet.age} tahun',
                            style: const TextStyle(
                              color: AppColors.text,
                            ),
                          ),
                          trailing: const Icon(
                            Icons.chevron_right,
                            color: AppColors.primary,
                          ),
                          isThreeLine: true,
                          onTap: () => openPetDetail(pet),
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}