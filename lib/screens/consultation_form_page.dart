
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../models/consultation_model.dart';
import '../models/pet_model.dart';
import '../services/consultation_service.dart';
import '../services/pet_health_service.dart';

class ConsultationFormPage extends StatefulWidget {
  final Map<String, dynamic> doctor;

  const ConsultationFormPage({
    super.key,
    required this.doctor,
  });

  @override
  State<ConsultationFormPage> createState() =>
      _ConsultationFormPageState();
}

class _ConsultationFormPageState
    extends State<ConsultationFormPage> {
  final ConsultationService consultationService =
      ConsultationService();

  final TextEditingController complaintController =
      TextEditingController();

  List<PetModel> pets = [];
  PetModel? selectedPet;

  DateTime? selectedDate;
  String? selectedTime;

  bool isLoading = true;
  bool isSaving = false;

  final List<String> availableTimes = [
    '09:00',
    '10:00',
    '11:00',
    '13:00',
    '14:00',
    '15:00',
    '16:00',
  ];

  @override
  void initState() {
    super.initState();
    loadPets();
  }

  @override
  void dispose() {
    complaintController.dispose();
    super.dispose();
  }

  // Mengambil data hewan dari Pet Health
  Future<void> loadPets() async {
    try {
      final result = await PetHealthService.getPets();

      if (!mounted) return;

      setState(() {
        pets = result;

        if (pets.isNotEmpty) {
          selectedPet = pets.first;
        }

        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      showMessage('Gagal memuat data hewan peliharaan.');
    }
  }

  // Memilih tanggal konsultasi
  Future<void> selectDate() async {
    final now = DateTime.now();

    final date = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? now,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 90)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: AppColors.white,
              surface: AppColors.white,
              onSurface: AppColors.darkBrown,
            ),
          ),
          child: child!,
        );
      },
    );

    if (date != null && mounted) {
      setState(() {
        selectedDate = date;
        selectedTime = null;
      });
    }
  }

  // Format tanggal
  String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }

  // Mengirim pengajuan konsultasi
  Future<void> submitConsultation() async {
    if (selectedPet == null) {
      showMessage(
        'Silakan tambahkan hewan peliharaan terlebih dahulu.',
      );
      return;
    }

    if (selectedDate == null) {
      showMessage('Silakan pilih tanggal konsultasi.');
      return;
    }

    if (selectedTime == null) {
      showMessage('Silakan pilih jam konsultasi.');
      return;
    }

    if (complaintController.text.trim().isEmpty) {
      showMessage('Silakan isi keluhan hewan peliharaan.');
      return;
    }

    setState(() {
      isSaving = true;
    });

    try {
      final consultation = ConsultationModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        petId: selectedPet!.id,
        petName: selectedPet!.name,
        doctorName: widget.doctor['name'],
        doctorSpecialty: widget.doctor['specialty'],
        consultationDate: formatDate(selectedDate!),
        consultationTime: selectedTime!,
        complaint: complaintController.text.trim(),
        status: 'Menunggu',
        createdAt: DateTime.now().toIso8601String(),
      );

      await consultationService.addConsultation(consultation);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Pengajuan konsultasi berhasil disimpan!',
          ),
          backgroundColor: AppColors.primary,
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      showMessage(
        'Gagal menyimpan konsultasi. Silakan coba lagi.',
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  // Menampilkan pesan
  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // Judul setiap bagian form
  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.darkBrown,
          fontSize: 14,
        ),
      ),
    );
  }

  // Container input
  Widget buildInputContainer({
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(
          color: AppColors.softCream,
        ),
      ),
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: AppColors.darkBrown,
        ),
        title: const Text(
          'Form Konsultasi',
          style: TextStyle(
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            )
          : pets.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.pets,
                          size: 65,
                          color: AppColors.primary,
                        ),
                        const SizedBox(height: 15),
                        const Text(
                          'Belum Ada Hewan Peliharaan',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkBrown,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Tambahkan profil hewan terlebih dahulu melalui menu Pet Health.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppColors.text,
                          ),
                        ),
                        const SizedBox(height: 15),
                        ElevatedButton(
                          onPressed: () => Navigator.pop(context),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.white,
                          ),
                          child: const Text('Kembali'),
                        ),
                      ],
                    ),
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Informasi dokter
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.softCream,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            const CircleAvatar(
                              backgroundColor: AppColors.primary,
                              child: Icon(
                                Icons.medical_services,
                                color: AppColors.white,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.doctor['name'],
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.darkBrown,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    widget.doctor['specialty'],
                                    style: const TextStyle(
                                      color: AppColors.text,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Pilih hewan
                      buildSectionTitle(
                        'Pilih Hewan Peliharaan',
                      ),
                      buildInputContainer(
                        child: DropdownButtonHideUnderline(
                          child: DropdownButton<PetModel>(
                            value: selectedPet,
                            isExpanded: true,
                            hint: const Text('Pilih hewan'),
                            items: pets.map((pet) {
                              return DropdownMenuItem<PetModel>(
                                value: pet,
                                child: Text(
                                  '${pet.name} (${pet.type})',
                                ),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedPet = value;
                              });
                            },
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Pilih tanggal
                      buildSectionTitle(
                        'Tanggal Konsultasi',
                      ),
                      InkWell(
                        onTap: selectDate,
                        borderRadius: BorderRadius.circular(13),
                        child: buildInputContainer(
                          child: Row(
                            children: [
                              const Icon(
                                Icons.calendar_month,
                                color: AppColors.primary,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  selectedDate == null
                                      ? 'Pilih tanggal konsultasi'
                                      : formatDate(selectedDate!),
                                  style: const TextStyle(
                                    color: AppColors.darkBrown,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.arrow_drop_down,
                                color: AppColors.text,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Pilih jam
                      buildSectionTitle('Jam Konsultasi'),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: availableTimes.map((time) {
                          final isSelected =
                              selectedTime == time;

                          return ChoiceChip(
                            label: Text(time),
                            selected: isSelected,
                            selectedColor: AppColors.primary,
                            backgroundColor: AppColors.white,
                            labelStyle: TextStyle(
                              color: isSelected
                                  ? AppColors.white
                                  : AppColors.darkBrown,
                            ),
                            onSelected: (_) {
                              setState(() {
                                selectedTime = time;
                              });
                            },
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 20),

                      // Keluhan
                      buildSectionTitle('Keluhan Hewan'),
                      TextField(
                        controller: complaintController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          hintText:
                              'Contoh: Hewan mengalami penurunan nafsu makan...',
                          hintStyle: const TextStyle(
                            color: AppColors.text,
                            fontSize: 12,
                          ),
                          filled: true,
                          fillColor: AppColors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: BorderSide.none,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(13),
                            borderSide: const BorderSide(
                              color: AppColors.softCream,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Tombol pengajuan
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isSaving
                              ? null
                              : submitConsultation,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.white,
                            disabledBackgroundColor:
                                AppColors.text,
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(13),
                            ),
                          ),
                          child: isSaving
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child:
                                      CircularProgressIndicator(
                                    color: AppColors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Text(
                                  'Ajukan Konsultasi',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
    );
  }
}
