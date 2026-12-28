
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../services/booking_service.dart';
import 'booking_history_page.dart';

class BookingGroomingPage extends StatefulWidget {
  final String serviceName;
  final String servicePrice;

  const BookingGroomingPage({
    super.key,
    required this.serviceName,
    required this.servicePrice,
  });

  @override
  State<BookingGroomingPage> createState() =>
      _BookingGroomingPageState();
}

class _BookingGroomingPageState extends State<BookingGroomingPage> {
  final _formKey = GlobalKey<FormState>();
  final petNameController = TextEditingController();
  final notesController = TextEditingController();

  String selectedPet = 'Kucing';
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  bool isLoading = false;

  @override
  void dispose() {
    petNameController.dispose();
    notesController.dispose();
    super.dispose();
  }

  Future<void> chooseDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now().add(const Duration(days: 1)),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );

    if (date != null && mounted) {
      setState(() => selectedDate = date);
    }
  }

  Future<void> chooseTime() async {
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null && mounted) {
      setState(() => selectedTime = time);
    }
  }

  Future<void> submitBooking() async {
    if (!_formKey.currentState!.validate()) return;

    if (selectedDate == null || selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Silakan pilih tanggal dan jam booking.'),
        ),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      await BookingService.addBooking(
        petName: petNameController.text.trim(),
        petType: selectedPet,
        serviceName: widget.serviceName,
        servicePrice: widget.servicePrice,
        date:
            '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
        time: selectedTime!.format(context),
        notes: notesController.text.trim(),
      );

      if (!mounted) return;

      setState(() => isLoading = false);

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) => AlertDialog(
          title: const Text('Booking Berhasil!'),
          content: Text(
            'Booking ${widget.serviceName} untuk '
            '${petNameController.text} berhasil disimpan.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.pop(context);

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        const BookingHistoryPage(),
                  ),
                );
              },
              child: const Text(
                'Lihat Riwayat',
                style: TextStyle(color: AppColors.primary),
              ),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() => isLoading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menyimpan booking: $e'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Booking Grooming',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Formulir Booking',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkBrown,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Lengkapi informasi berikut untuk memesan layanan grooming.',
                style: TextStyle(color: AppColors.text),
              ),
              const SizedBox(height: 22),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.softCream,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Layanan Dipilih',
                      style: TextStyle(color: AppColors.text),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      widget.serviceName,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBrown,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      widget.servicePrice,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              const Text(
                'Nama Hewan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: petNameController,
                decoration: InputDecoration(
                  hintText: 'Masukkan nama hewan',
                  prefixIcon: const Icon(
                    Icons.pets,
                    color: AppColors.primary,
                  ),
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Nama hewan wajib diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),

              const Text(
                'Jenis Hewan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                initialValue: selectedPet,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: ['Kucing', 'Anjing', 'Lainnya']
                    .map((pet) => DropdownMenuItem(
                          value: pet,
                          child: Text(pet),
                        ))
                    .toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedPet = value);
                  }
                },
              ),
              const SizedBox(height: 18),

              const Text(
                'Tanggal Grooming',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: chooseDate,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  selectedDate == null
                      ? 'Pilih Tanggal'
                      : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 50),
                  side: const BorderSide(
                    color: AppColors.lightBrown,
                  ),
                ),
              ),
              const SizedBox(height: 18),

              const Text(
                'Jam Grooming',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              OutlinedButton.icon(
                onPressed: chooseTime,
                icon: const Icon(Icons.access_time),
                label: Text(
                  selectedTime == null
                      ? 'Pilih Jam'
                      : selectedTime!.format(context),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 50),
                  side: const BorderSide(
                    color: AppColors.lightBrown,
                  ),
                ),
              ),
              const SizedBox(height: 18),

              const Text(
                'Catatan Tambahan',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Contoh: Hewan memiliki kulit sensitif',
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: isLoading ? null : submitBooking,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(
                          color: AppColors.white,
                        )
                      : const Text(
                          'Booking Sekarang',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
