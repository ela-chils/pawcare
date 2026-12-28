
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import '../services/cart_service.dart';

class ProductDetailPage extends StatefulWidget {
  final String name;
  final String category;
  final String price;
  final IconData icon;

  const ProductDetailPage({
    super.key,
    required this.name,
    required this.category,
    required this.price,
    required this.icon,
  });

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int quantity = 1;

  // Menambahkan produk ke keranjang
  void addToCart() {
    final productPrice = int.parse(
      widget.price.replaceAll(RegExp(r'[^0-9]'), ''),
    );

    CartService.addItem(
      name: widget.name,
      category: widget.category,
      price: productPrice,
      quantity: quantity,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${widget.name} berhasil ditambahkan ke keranjang!',
        ),
        backgroundColor: AppColors.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      // APP BAR
      appBar: AppBar(
        title: const Text(
          'Detail Produk',
          style: TextStyle(
            color: AppColors.darkBrown,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.background,
        elevation: 0,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // GAMBAR PRODUK
            Container(
              width: double.infinity,
              height: 250,
              decoration: BoxDecoration(
                color: AppColors.softCream,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Icon(
                widget.icon,
                size: 110,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 22),

            // NAMA PRODUK
            Text(
              widget.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),

            const SizedBox(height: 8),

            // KATEGORI
            Text(
              widget.category,
              style: const TextStyle(
                fontSize: 14,
                color: Color(0xFF8B7765),
              ),
            ),

            const SizedBox(height: 12),

            // HARGA
            Text(
              widget.price,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 25),

            const Divider(color: AppColors.softCream),

            const SizedBox(height: 15),

            // DESKRIPSI PRODUK
            const Text(
              'Deskripsi Produk',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Produk pilihan PawCare untuk membantu memenuhi '
              'kebutuhan hewan kesayanganmu. Pilih produk terbaik '
              'agar hewan peliharaan tetap sehat dan nyaman.',
              style: TextStyle(
                fontSize: 14,
                height: 1.6,
                color: Color(0xFF8B7765),
              ),
            ),

            const SizedBox(height: 25),

            // JUMLAH PRODUK
            const Text(
              'Jumlah Produk',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (quantity > 1) {
                      setState(() {
                        quantity--;
                      });
                    }
                  },
                  icon: const Icon(
                    Icons.remove_circle_outline,
                  ),
                  color: AppColors.primary,
                ),

                Text(
                  '$quantity',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBrown,
                  ),
                ),

                IconButton(
                  onPressed: () {
                    setState(() {
                      quantity++;
                    });
                  },
                  icon: const Icon(
                    Icons.add_circle_outline,
                  ),
                  color: AppColors.primary,
                ),
              ],
            ),

            const SizedBox(height: 25),

            // TOMBOL TAMBAH KE KERANJANG
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: addToCart,
                icon: const Icon(
                  Icons.shopping_cart_outlined,
                ),
                label: const Text(
                  'Tambah ke Keranjang',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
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