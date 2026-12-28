class CartItem {
  final String name;
  final String category;
  final int price;
  int quantity;

  CartItem({
    required this.name,
    required this.category,
    required this.price,
    this.quantity = 1,
  });

  int get subtotal => price * quantity;
}

class CartService {
  static final List<CartItem> items = [];

  // Menambahkan produk ke keranjang
  static void addItem({
    required String name,
    required String category,
    required int price,
    required int quantity,
  }) {
    final index = items.indexWhere(
      (item) => item.name == name,
    );

    if (index != -1) {
      items[index].quantity += quantity;
    } else {
      items.add(
        CartItem(
          name: name,
          category: category,
          price: price,
          quantity: quantity,
        ),
      );
    }
  }

  // Menambah jumlah produk
  static void increaseQuantity(CartItem item) {
    item.quantity++;
  }

  // Mengurangi jumlah produk
  static void decreaseQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    }
  }

  // Menghapus produk
  static void removeItem(CartItem item) {
    items.remove(item);
  }

  // Menghitung total harga
  static int get totalPrice {
    return items.fold(
      0,
      (total, item) => total + item.subtotal,
    );
  }

  // Mengosongkan keranjang
  static void clearCart() {
    items.clear();
  }
}