
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../models/health_record_model.dart';
import '../models/pet_model.dart';
import '../services/pet_health_service.dart';

class AddHealthRecordPage extends StatefulWidget {
  final PetModel pet;

  const AddHealthRecordPage({
    super.key,
    required this.pet,
  });

  @override
  State<AddHealthRecordPage> createState() =>
      _AddHealthRecordPageState();
}

class _AddHealthRecordPageState
    extends State<AddHealthRecordPage> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String selectedCategory = 'Vaksinasi';
  DateTime selectedDate = DateTime.now();
  DateTime? nextDate;

  bool isLoading = false;

  final List<String> categories = [
    'Vaksinasi',
    'Pemeriksaan',
    'Pengobatan',
    'Perawatan',
    'Lainnya',
  ];

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  String formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  Future<void> chooseDate({bool isNextDate = false}) async {
    final initialDate = isNextDate
        ? (nextDate ?? selectedDate)
        : selectedDate;

    final date = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: isNextDate
          ? 'Pilih Jadwal Berikutnya'
          : 'Pilih Tanggal Pemeriksaan',
    );

    if (date == null || !mounted) return;

    setState(() {
      if (isNextDate) {
        nextDate = date;
      } else {
        selectedDate = date;
      }
    });
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    required String hint,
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

  Widget buildDateField({
    required String label,
    required String value,
    required VoidCallback onTap,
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
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 16,
            ),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_month,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    value,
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
      ],
    );
  }

  Future<void> saveRecord() async {
    if (titleController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Judul dan deskripsi wajib diisi!'),
        ),
      );
      return;
    }

    if (nextDate != null &&
        nextDate!.isBefore(selectedDate)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Jadwal berikutnya tidak boleh sebelum tanggal catatan.',
          ),
        ),
      );
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      final record = HealthRecordModel(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        petId: widget.pet.id,
        title: titleController.text.trim(),
        category: selectedCategory,
        date: formatDate(selectedDate),
        description: descriptionController.text.trim(),
        nextDate: nextDate == null
            ? null
            : formatDate(nextDate!),
      );

      await PetHealthService.addRecord(record);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Catatan kesehatan berhasil disimpan!',
          ),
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
          content: Text('Gagal menyimpan catatan: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tambah Catatan Kesehatan',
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
              'Catatan Kesehatan',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Tambahkan riwayat kesehatan untuk ${widget.pet.name}.',
              style: const TextStyle(
                color: AppColors.text,
              ),
            ),
            const SizedBox(height: 24),

            // Nama hewan
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors.softCream,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.pets,
                    color: AppColors.primary,
                    size: 28,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Hewan Peliharaan',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.text,
                          ),
                        ),
                        Text(
                          widget.pet.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.darkBrown,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            buildTextField(
              label: 'Judul Catatan',
              controller: titleController,
              hint: 'Contoh: Vaksin Rabies',
            ),

            const SizedBox(height: 18),

            const Text(
              'Kategori Kesehatan',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.darkBrown,
              ),
            ),
            const SizedBox(height: 8),

            DropdownButtonFormField<String>(
              value: selectedCategory,
              decoration: InputDecoration(
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              items: categories.map((category) {
                return DropdownMenuItem(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedCategory = value;
                  });
                }
              },
            ),

            const SizedBox(height: 18),

            buildDateField(
              label: 'Tanggal Pemeriksaan / Perawatan',
              value: formatDate(selectedDate),
              onTap: () => chooseDate(),
            ),

            const SizedBox(height: 18),

            buildDateField(
              label: 'Jadwal Berikutnya (Opsional)',
              value: nextDate == null
                  ? 'Pilih tanggal berikutnya'
                  : formatDate(nextDate!),
              onTap: () => chooseDate(isNextDate: true),
            ),

            if (nextDate != null)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    setState(() {
                      nextDate = null;
                    });
                  },
                  child: const Text(
                    'Hapus jadwal berikutnya',
                    style: TextStyle(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),

            const SizedBox(height: 18),

            buildTextField(
              label: 'Deskripsi / Keterangan',
              controller: descriptionController,
              hint: 'Masukkan hasil pemeriksaan atau keterangan kesehatan hewan...',
              maxLines: 4,
            ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : saveRecord,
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
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text(
                        'Simpan Catatan',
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