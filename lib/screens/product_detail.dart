
import 'package:material_ui/material_ui.dart';
import '../models/product.dart';

// digunakan untuk menampilkan informasi produk yang dipilih.
class ProductDetail extends StatelessWidget {
  // menerima data dari halaman ProductList.
  final Product product;

  const ProductDetail({
    super.key,
    required this.product,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Detail'),
      ),
      // SingleChildScrollView digunakan untuk scroll
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              Container(
                width: double.infinity,
                height: 250,
                color: Colors.grey.shade200,
                child: const Icon(
                  Icons.image,
                  size: 80,
                ),
              ),

              const SizedBox(height: 20),

              // Product Name
              Text(
                product.name,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // Product Category
              Text(
                product.category,
                style: TextStyle(
                  color: Colors.grey.shade600,
                ),
              ),

              const SizedBox(height: 12),

              // Product Price
              Text(
                'Rp${product.price}',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

              // Product Description
              Text(
                product.description,
                style: const TextStyle(fontSize: 15),
              ),

              const SizedBox(height: 24),

              // Add to Cart Button
              SizedBox(
                width: double.infinity,
                // digunakan sebagai tombol interaksi Add to Cart.
                child: ElevatedButton(
                  onPressed: () {
                    // menampilkan pesan sementara ketika tombol ditekan.
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Product added to cart!'),
                      ),
                    );
                  },
                  child: const Text('Add to Cart'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
