
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../models/health_record_model.dart';
import '../services/pet_health_service.dart';

class EditHealthRecordPage extends StatefulWidget {
  final HealthRecordModel record;

  const EditHealthRecordPage({
    super.key,
    required this.record,
  });

  @override
  State<EditHealthRecordPage> createState() =>
      _EditHealthRecordPageState();
}

class _EditHealthRecordPageState
    extends State<EditHealthRecordPage> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;

  late String selectedCategory;
  late DateTime selectedDate;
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
  void initState() {
    super.initState();

    final record = widget.record;

    titleController = TextEditingController(
      text: record.title,
    );

    descriptionController = TextEditingController(
      text: record.description,
    );

    selectedCategory = categories.contains(record.category)
        ? record.category
        : 'Lainnya';

    selectedDate = _parseDate(record.date);

    if (record.nextDate != null &&
        record.nextDate!.isNotEmpty) {
      nextDate = _parseDate(record.nextDate!);
    }
  }

  DateTime _parseDate(String value) {
    try {
      final parts = value.split('/');
      return DateTime(
        int.parse(parts[2]),
        int.parse(parts[1]),
        int.parse(parts[0]),
      );
    } catch (_) {
      return DateTime.now();
    }
  }

  String formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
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

  Future<void> saveChanges() async {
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
      final updatedRecord = HealthRecordModel(
        id: widget.record.id,
        petId: widget.record.petId,
        title: titleController.text.trim(),
        category: selectedCategory,
        date: formatDate(selectedDate),
        description: descriptionController.text.trim(),
        nextDate: nextDate == null
            ? null
            : formatDate(nextDate!),
      );

      await PetHealthService.updateRecord(updatedRecord);

      if (!mounted) return;

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal mengubah catatan: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Edit Catatan Kesehatan',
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
              'Perbarui Catatan',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ubah informasi riwayat kesehatan hewan peliharaan.',
              style: TextStyle(color: AppColors.text),
            ),
            const SizedBox(height: 24),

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
              hint: 'Masukkan keterangan kesehatan hewan...',
              maxLines: 4,
            ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : saveChanges,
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
                        'Simpan Perubahan',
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