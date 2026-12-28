import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../models/pet_model.dart';
import '../services/pet_health_service.dart';

class AddPetPage extends StatefulWidget {
  const AddPetPage({super.key});

  @override
  State<AddPetPage> createState() => _AddPetPageState();
}

class _AddPetPageState extends State<AddPetPage> {
  final nameController = TextEditingController();
  final breedController = TextEditingController();
  final ageController = TextEditingController();
  final notesController = TextEditingController();

  String selectedType = 'Kucing';
  String selectedGender = 'Jantan';
  bool isLoading = false;

  @override
  void dispose() {
    nameController.dispose();
    breedController.dispose();
    ageController.dispose();
    notesController.dispose();
    super.dispose();
  }

  Future<void> savePet() async {
    if (nameController.text.trim().isEmpty ||
        breedController.text.trim().isEmpty ||
        ageController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Nama, ras, dan umur wajib diisi!'),
        ),
      );
      return;
    }

    final age = int.tryParse(ageController.text.trim());

    if (age == null || age < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Umur harus berupa angka yang valid!'),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    final pet = PetModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      name: nameController.text.trim(),
      type: selectedType,
      breed: breedController.text.trim(),
      age: age,
      gender: selectedGender,
      notes: notesController.text.trim(),
    );

    await PetHealthService.addPet(pet);

    if (!mounted) return;

    setState(() {
      isLoading = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Hewan peliharaan berhasil ditambahkan!'),
      ),
    );

    Navigator.pop(context, true);
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: AppColors.darkBrown,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: AppColors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tambah Hewan',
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Profil Hewan Peliharaan',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Lengkapi informasi hewan kesayanganmu.',
              style: TextStyle(color: AppColors.text),
            ),
            const SizedBox(height: 24),

            buildTextField(
              label: 'Nama Hewan',
              controller: nameController,
              hint: 'Contoh: Mochi',
            ),
            const SizedBox(height: 18),

            const Text(
              'Jenis Hewan',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.darkBrown,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedType,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              items: ['Kucing', 'Anjing', 'Lainnya']
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedType = value;
                  });
                }
              },
            ),
            const SizedBox(height: 18),

            buildTextField(
              label: 'Ras / Jenis',
              controller: breedController,
              hint: 'Contoh: Persia, Anggora, Golden Retriever',
            ),
            const SizedBox(height: 18),

            buildTextField(
              label: 'Umur (tahun)',
              controller: ageController,
              hint: 'Contoh: 2',
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 18),

            const Text(
              'Jenis Kelamin',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.darkBrown,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedGender,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              items: ['Jantan', 'Betina']
                  .map(
                    (gender) => DropdownMenuItem(
                      value: gender,
                      child: Text(gender),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedGender = value;
                  });
                }
              },
            ),
            const SizedBox(height: 18),

            buildTextField(
              label: 'Catatan (Opsional)',
              controller: notesController,
              hint: 'Contoh: Alergi makanan tertentu',
              maxLines: 3,
            ),
            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : savePet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text(
                        'Simpan Profil Hewan',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}