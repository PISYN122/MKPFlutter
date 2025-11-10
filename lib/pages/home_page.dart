import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_list.dart';
import 'add_product_page.dart';  
import 'details_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Product> _products = [
    Product(name: "Борошно", unit: "кг", quantity: 5, price: 32.5),
    Product(name: "Цукор", unit: "кг", quantity: 3, price: 28),
    Product(name: "Яйця", unit: "шт", quantity: 10, price: 3.5),
  ];

  String _filter = '';

  void _addProduct(Product p) {
    setState(() => _products.add(p));
  }

  void _deleteProduct(Product p) {
    setState(() => _products.remove(p));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _products
        .where((p) => p.name.toLowerCase().contains(_filter.toLowerCase()))
        .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Довідник кухарки')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Фільтр за назвою',
                border: OutlineInputBorder(),
              ),
              onChanged: (val) => setState(() => _filter = val),
            ),
          ),
          Expanded(
            child: ProductList(
              products: filtered,
              onDelete: _deleteProduct,
              onTap: (p) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailsPage(product: p),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newProduct = await Navigator.push<Product>(
            context,
            MaterialPageRoute(builder: (_) => AddProductPage()),
          );
          if (newProduct != null) _addProduct(newProduct);
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
