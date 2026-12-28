
import 'package:material_ui/material_ui.dart';

import '../core/constants/app_colors.dart';
import 'product_detail_page.dart';
import 'cart_page.dart';

class PetShopPage extends StatelessWidget {
  const PetShopPage({super.key});

  final List<Map<String, dynamic>> products = const [
    {
      'name': 'Royal Canin',
      'category': 'Makanan Kucing',
      'price': 'Rp85.000',
      'icon': Icons.pets,
    },
    {
      'name': 'Dog Food Premium',
      'category': 'Makanan Anjing',
      'price': 'Rp95.000',
      'icon': Icons.fastfood,
    },
    {
      'name': 'Cat Shampoo',
      'category': 'Perawatan',
      'price': 'Rp35.000',
      'icon': Icons.cleaning_services,
    },
    {
      'name': 'Pet Toy',
      'category': 'Mainan Hewan',
      'price': 'Rp25.000',
      'icon': Icons.toys,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Pet Shop',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColors.darkBrown,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.background,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CartPage(),
                ),
              );
            },
            icon: const Icon(
              Icons.shopping_cart_outlined,
              color: AppColors.primary,
            ),
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Temukan Kebutuhan Hewanmu!',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Berbagai kebutuhan terbaik untuk sahabat berbulu.',
              style: TextStyle(
                color: Color(0xFF8B7765),
              ),
            ),

            const SizedBox(height: 20),

            // PENCARIAN
            TextField(
              decoration: InputDecoration(
                hintText: 'Cari produk...',
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.primary,
                ),
                filled: true,
                fillColor: AppColors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Produk Populer',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.darkBrown,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];

                  return InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductDetailPage(
                            name: product['name'] as String,
                            category: product['category'] as String,
                            price: product['price'] as String,
                            icon: product['icon'] as IconData,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Center(
                              child: Icon(
                                product['icon'] as IconData,
                                size: 55,
                                color: AppColors.lightBrown,
                              ),
                            ),
                          ),

                          Text(
                            product['name'] as String,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkBrown,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            product['category'] as String,
                            style: const TextStyle(
                              fontSize: 11,
                              color: Color(0xFF8B7765),
                            ),
                          ),

                          const SizedBox(height: 8),

                          Text(
                            product['price'] as String,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}