
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../models/pet_model.dart';
import '../models/health_record_model.dart';
import '../services/pet_health_service.dart';
import 'add_health_record_page.dart';
import 'edit_health_record_page.dart';
import 'edit_pet_page.dart';

class PetDetailPage extends StatefulWidget {
  final PetModel pet;

  const PetDetailPage({
    super.key,
    required this.pet,
  });

  @override
  State<PetDetailPage> createState() => _PetDetailPageState();
}

class _PetDetailPageState extends State<PetDetailPage> {
  List<HealthRecordModel> records = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadRecords();
  }

  Future<void> loadRecords() async {
    try {
      final data = await PetHealthService.getRecordsByPet(
        widget.pet.id,
      );

      if (!mounted) return;

      setState(() {
        records = data;
        isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal memuat riwayat kesehatan: $e'),
        ),
      );
    }
  }

  Future<void> openAddRecordPage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddHealthRecordPage(
          pet: widget.pet,
        ),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await loadRecords();
    }
  }

  Future<void> editRecord(HealthRecordModel record) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditHealthRecordPage(
          record: record,
        ),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      await loadRecords();
    }
  }

  Future<void> deleteRecord(HealthRecordModel record) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Catatan?'),
          content: Text(
            'Apakah kamu yakin ingin menghapus catatan '
            '"${record.title}"?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text(
                'Batal',
                style: TextStyle(
                  color: AppColors.text,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text(
                'Hapus',
                style: TextStyle(
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    try {
      await PetHealthService.deleteRecord(record.id);

      if (!mounted) return;

      await loadRecords();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Catatan kesehatan berhasil dihapus.'),
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menghapus catatan: $e'),
        ),
      );
    }
  }

  Future<void> editPet() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditPetPage(
          pet: widget.pet,
        ),
      ),
    );

    if (!mounted) return;

    if (result == true) {
      Navigator.pop(context, true);
    }
  }

  Future<void> deletePet() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Profil Hewan?'),
          content: Text(
            'Apakah kamu yakin ingin menghapus profil '
            '${widget.pet.name}? Seluruh riwayat kesehatannya '
            'juga akan dihapus.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text(
                'Batal',
                style: TextStyle(
                  color: AppColors.text,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text(
                'Hapus',
                style: TextStyle(
                  color: Colors.red,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    try {
      await PetHealthService.deletePet(widget.pet.id);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profil hewan berhasil dihapus.'),
        ),
      );

      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Gagal menghapus profil hewan: $e'),
        ),
      );
    }
  }

  IconData getPetIcon() {
    return Icons.pets;
  }

  Widget buildInfoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.softCream,
            child: Icon(
              icon,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.text,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    color: AppColors.darkBrown,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildRecordCard(HealthRecordModel record) {
    return Card(
      color: AppColors.white,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.only(
          left: 14,
          right: 6,
          top: 8,
          bottom: 8,
        ),
        leading: CircleAvatar(
          backgroundColor: AppColors.softCream,
          child: Icon(
            record.category.toLowerCase() == 'vaksinasi'
                ? Icons.vaccines
                : Icons.medical_services,
            color: AppColors.primary,
          ),
        ),
        title: Text(
          record.title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.darkBrown,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Kategori: ${record.category}'),
              Text('Tanggal: ${record.date}'),
              if (record.description.isNotEmpty)
                Text('Catatan: ${record.description}'),
              if (record.nextDate != null &&
                  record.nextDate!.isNotEmpty)
                Text('Jadwal berikutnya: ${record.nextDate}'),
            ],
          ),
        ),
        isThreeLine: true,
        trailing: PopupMenuButton<String>(
          icon: const Icon(
            Icons.more_vert,
            color: AppColors.text,
          ),
          onSelected: (value) {
            if (value == 'edit') {
              editRecord(record);
            } else if (value == 'delete') {
              deleteRecord(record);
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(
                    Icons.edit,
                    size: 19,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: 10),
                  Text('Edit'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(
                    Icons.delete,
                    size: 19,
                    color: Colors.red,
                  ),
                  SizedBox(width: 10),
                  Text('Hapus'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pet = widget.pet;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Detail Hewan',
          style: TextStyle(
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.background,
        iconTheme: const IconThemeData(
          color: AppColors.darkBrown,
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const Icon(
              Icons.more_vert,
              color: AppColors.darkBrown,
            ),
            onSelected: (value) {
              if (value == 'edit') {
                editPet();
              } else if (value == 'delete') {
                deletePet();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'edit',
                child: Row(
                  children: [
                    Icon(
                      Icons.edit,
                      size: 20,
                      color: AppColors.primary,
                    ),
                    SizedBox(width: 10),
                    Text('Edit Profil'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'delete',
                child: Row(
                  children: [
                    Icon(
                      Icons.delete,
                      size: 20,
                      color: Colors.red,
                    ),
                    SizedBox(width: 10),
                    Text('Hapus Hewan'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: loadRecords,
        color: AppColors.primary,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 42,
                    backgroundColor: AppColors.softCream,
                    child: Icon(
                      getPetIcon(),
                      size: 45,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    pet.name,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: AppColors.darkBrown,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${pet.type} • ${pet.breed}',
                    style: const TextStyle(
                      color: AppColors.text,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'Informasi Hewan',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),
            const SizedBox(height: 12),

            buildInfoCard(
              icon: Icons.cake,
              title: 'Umur',
              value: '${pet.age} tahun',
            ),
            const SizedBox(height: 10),

            buildInfoCard(
              icon: Icons.wc,
              title: 'Jenis Kelamin',
              value: pet.gender,
            ),
            const SizedBox(height: 10),

            buildInfoCard(
              icon: Icons.notes,
              title: 'Catatan',
              value: pet.notes?.isNotEmpty == true
                  ? pet.notes!
                  : 'Tidak ada catatan',
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: openAddRecordPage,
                icon: const Icon(Icons.add),
                label: const Text('Tambah Catatan Kesehatan'),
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

            const SizedBox(height: 25),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Riwayat Kesehatan',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),
                Text(
                  '${records.length} Catatan',
                  style: const TextStyle(
                    color: AppColors.text,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            if (isLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(
                    color: AppColors.primary,
                  ),
                ),
              )
            else if (records.isEmpty)
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.health_and_safety,
                      size: 45,
                      color: AppColors.lightBrown,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Belum Ada Riwayat Kesehatan',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkBrown,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Catatan kesehatan hewan akan muncul di sini.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppColors.text,
                      ),
                    ),
                  ],
                ),
              )
            else
              ...records.map(buildRecordCard),
          ],
        ),
      ),
    );
  }
}