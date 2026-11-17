import 'package:material_ui/material_ui.dart';
import 'screens/product_list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,  // Menghilangkan banner DEBUG.
      title: 'Abintech',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F0E8),
      ),
      home: const ProductList(),  // Menentukan halaman pertama aplikasi.
    );
  }
}