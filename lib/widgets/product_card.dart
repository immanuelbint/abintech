import 'package:material_ui/material_ui.dart';
import '../models/product.dart';

// digunakan sebagai widget untuk menampilkan satu produk.
class ProductCard extends StatelessWidget {
  // product menyimpan data produk yang akan ditampilkan.
  final Product product;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // card digunakan sebagai wadah tampilan setiap produk.
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // membuat area gambar mengisi ruang yang tersedia.
            Expanded(
              // container digunakan sebagai area gambar sementara.
              child: Container(
                width: double.infinity,
                color: Colors.grey.shade200,
                child: const Icon(
                  Icons.image,
                  size: 50,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // menampilkan nama dan harga produk.
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const SizedBox(height: 6),

                  Text(
                    'Rp${product.price}',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
