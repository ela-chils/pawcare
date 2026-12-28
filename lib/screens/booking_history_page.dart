
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../services/booking_service.dart';

class BookingHistoryPage extends StatefulWidget {
  const BookingHistoryPage({super.key});

  @override
  State<BookingHistoryPage> createState() =>
      _BookingHistoryPageState();
}

class _BookingHistoryPageState extends State<BookingHistoryPage> {
  List<Map<String, dynamic>> bookings = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadBookings();
  }

  Future<void> loadBookings() async {
    final result = await BookingService.getBookings();

    if (!mounted) return;

    setState(() {
      bookings = result.reversed.toList();
      isLoading = false;
    });
  }

  Future<void> deleteBooking(String id) async {
    await BookingService.deleteBooking(id);
    await loadBookings();

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Riwayat booking berhasil dihapus'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Riwayat Booking',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.darkBrown,
          ),
        ),
        backgroundColor: AppColors.background,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : bookings.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.calendar_month,
                        size: 75,
                        color: AppColors.lightBrown,
                      ),
                      const SizedBox(height: 15),
                      const Text(
                        'Belum Ada Booking',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.darkBrown,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Booking Grooming kamu akan muncul di sini.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AppColors.text),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: loadBookings,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: bookings.length,
                    itemBuilder: (context, index) {
                      final booking = bookings[index];

                      return Card(
                        color: AppColors.white,
                        margin: const EdgeInsets.only(bottom: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.pets,
                                    color: AppColors.primary,
                                    size: 28,
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      booking['serviceName'] ?? '-',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.darkBrown,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      deleteBooking(
                                        booking['id'].toString(),
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                    ),
                                  ),
                                ],
                              ),
                              const Divider(),
                              _infoRow(
                                'Nama Hewan',
                                booking['petName'] ?? '-',
                              ),
                              _infoRow(
                                'Jenis Hewan',
                                booking['petType'] ?? '-',
                              ),
                              _infoRow(
                                'Tanggal',
                                booking['date'] ?? '-',
                              ),
                              _infoRow(
                                'Jam',
                                booking['time'] ?? '-',
                              ),
                              _infoRow(
                                'Harga',
                                booking['servicePrice'] ?? '-',
                              ),
                              if ((booking['notes'] ?? '')
                                  .toString()
                                  .isNotEmpty)
                                _infoRow(
                                  'Catatan',
                                  booking['notes'],
                                ),
                              const SizedBox(height: 10),
                              Align(
                                alignment: Alignment.centerRight,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.softCream,
                                    borderRadius:
                                        BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    booking['status'] ?? 'Menunggu',
                                    style: const TextStyle(
                                      color: AppColors.darkBrown,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(color: AppColors.text),
            ),
          ),
          const Text(': '),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.darkBrown,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
