import 'package:flutter/material.dart';
import '../models/product.dart';

class DetailsPage extends StatelessWidget {
  final Product product;

  const DetailsPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Деталі: ${product.name}')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Назва: ${product.name}', style: const TextStyle(fontSize: 20)),
            Text('Одиниці: ${product.unit}', style: const TextStyle(fontSize: 18)),
            Text('Кількість: ${product.quantity}', style: const TextStyle(fontSize: 18)),
            Text('Ціна: ${product.price} грн', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Text(
              'Загальна вартість: ${(product.quantity * product.price).toStringAsFixed(2)} грн',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
