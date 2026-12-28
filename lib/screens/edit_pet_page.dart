
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../models/pet_model.dart';
import '../services/pet_health_service.dart';

class EditPetPage extends StatefulWidget {
  final PetModel pet;

  const EditPetPage({
    super.key,
    required this.pet,
  });

  @override
  State<EditPetPage> createState() => _EditPetPageState();
}

class _EditPetPageState extends State<EditPetPage> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController nameController;
  late TextEditingController breedController;
  late TextEditingController ageController;
  late TextEditingController notesController;

  late String selectedType;
  late String selectedGender;

  bool isLoading = false;

  final List<String> petTypes = [
    'Kucing',
    'Anjing',
    'Lainnya',
  ];

  final List<String> genders = [
    'Jantan',
    'Betina',
  ];

  @override
  void initState() {
    super.initState();

    final pet = widget.pet;

    nameController = TextEditingController(text: pet.name);
    breedController = TextEditingController(text: pet.breed);
    ageController = TextEditingController(text: pet.age.toString());
    notesController = TextEditingController(text: pet.notes ?? '');

    selectedType = petTypes.contains(pet.type)
        ? pet.type
        : 'Lainnya';

    selectedGender = genders.contains(pet.gender)
        ? pet.gender
        : 'Jantan';
  }

  @override
  void dispose() {
    nameController.dispose();
    breedController.dispose();
    ageController.dispose();
    notesController.dispose();
    super.dispose();
  }

  Future<void> savePet() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    try {
      final updatedPet = PetModel(
        id: widget.pet.id,
        name: nameController.text.trim(),
        type: selectedType,
        breed: breedController.text.trim(),
        age: int.parse(ageController.text.trim()),
        gender: selectedGender,
        notes: notesController.text.trim(),
      );

      await PetHealthService.updatePet(updatedPet);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil hewan berhasil diperbarui!'),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal memperbarui profil hewan: $e'),
        ),
      );
    }
  }

  InputDecoration inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(
        icon,
        color: AppColors.primary,
      ),
      filled: true,
      fillColor: AppColors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: AppColors.softCream,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'Edit Profil Hewan',
          style: TextStyle(
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.background,
        iconTheme: const IconThemeData(
          color: AppColors.darkBrown,
        ),
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Perbarui Informasi Hewan',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ubah informasi profil hewan peliharaanmu di bawah ini.',
              style: TextStyle(
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 25),

            TextFormField(
              controller: nameController,
              decoration: inputDecoration(
                'Nama Hewan',
                Icons.pets,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Nama hewan wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: selectedType,
              decoration: inputDecoration(
                'Jenis Hewan',
                Icons.category,
              ),
              items: petTypes.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(type),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedType = value;
                  });
                }
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: breedController,
              decoration: inputDecoration(
                'Ras Hewan',
                Icons.pets,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Ras hewan wajib diisi';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: ageController,
              keyboardType: TextInputType.number,
              decoration: inputDecoration(
                'Umur (tahun)',
                Icons.cake,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Umur wajib diisi';
                }

                final age = int.tryParse(value.trim());

                if (age == null || age < 0) {
                  return 'Masukkan umur dalam angka yang valid';
                }

                return null;
              },
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<String>(
              value: selectedGender,
              decoration: inputDecoration(
                'Jenis Kelamin',
                Icons.wc,
              ),
              items: genders.map((gender) {
                return DropdownMenuItem(
                  value: gender,
                  child: Text(gender),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedGender = value;
                  });
                }
              },
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: notesController,
              maxLines: 3,
              decoration: inputDecoration(
                'Catatan Tambahan (Opsional)',
                Icons.notes,
              ),
            ),
            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : savePet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: isLoading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Text(
                        'Simpan Perubahan',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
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