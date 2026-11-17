import 'package:material_ui/material_ui.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'product_detail.dart';

// Class statelesswidget untuk menampilkan daftar produk dari data dummy
class ProductList extends StatelessWidget {
  const ProductList({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold struktur dasar halaman aplikasi.
    return Scaffold(
      appBar: AppBar(
        title: const Text('Abintech'),

        leading: IconButton(
          icon: const Icon(Icons.menu),
          onPressed: () {
            // Menu action
          },
        ),

        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Search action
            },
          ),

          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: () {
              // Filter action
            },
          ),
        ],
      ),
      // digunakan untuk menampilkan produk dalam bentuk grid.
      body: GridView.count(
        crossAxisCount: 2,
        padding: const EdgeInsets.all(16.0),
        childAspectRatio: 8.0 / 9.0,
        // products.map() digunakan untuk mengubah setiap data produk menjadi widget ProductCard.
        children: products.map((product) {
          return ProductCard(
            product: product,
            onTap: () {
              // digunakan untuk berpindah ke halaman detail produk.
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetail(
                    product: product,
                  ),
                ),
              );
            },
          );
        }).toList(),
      ),
    );
  }
}
// list data produk sementara (dummy data).
final List<Product> products = [
  Product(
    name: 'Wireless Headphone',
    category: 'Electronics',
    price: 250000,
    image: 'assets/images/headphone.jpg',
    description: 'Wireless headphone for everyday listening.',
  ),

  Product(
    name: 'Keyboard Mechanical',
    category: 'Electronics',
    price: 350000,
    image: 'assets/images/keyboard.jpg',
    description: 'Mechanical keyboard for gaming and everyday need.',
  ),

  Product(
    name: 'Mouse Wireless',
    category: 'Electronics',
    price: 180000,
    image: 'assets/images/mouse.jpg',
    description: 'An wireless mouse that can switch between wired and bluetooth.',
  ),

  Product(
    name: 'Headset',
    category: 'Electronics',
    price: 220000,
    image: 'assets/images/headset.jpg',
    description: 'Gaming headset for everyday use.',
  ),
];