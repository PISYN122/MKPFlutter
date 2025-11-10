import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_card.dart'; 

class ProductList extends StatelessWidget {
  final List<Product> products;
  final Function(Product) onDelete;
  final Function(Product) onTap;

  const ProductList({
    super.key,
    required this.products,
    required this.onDelete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (products.isEmpty) {
      return const Center(child: Text('Список продуктів порожній.'));
    }
    return ListView.builder(
      itemCount: products.length,
      itemBuilder: (context, index) {
        final p = products[index];
        return ProductCard(
          product: p,
          onDelete: () => onDelete(p),
          onTap: () => onTap(p),
        );
      },
    );
  }
}
