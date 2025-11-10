import 'package:flutter/material.dart';
import '../models/product.dart';

class AddProductPage extends StatefulWidget {
  const AddProductPage({super.key});

  @override
  State<AddProductPage> createState() => _AddProductPageState();
}

class _AddProductPageState extends State<AddProductPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _unitCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController();
  final _priceCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Додати продукт')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Назва продукту'),
                validator: (v) => v!.isEmpty ? 'Введіть назву' : null,
              ),
              TextFormField(
                controller: _unitCtrl,
                decoration: const InputDecoration(labelText: 'Одиниця виміру'),
              ),
              TextFormField(
                controller: _qtyCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Кількість'),
              ),
              TextFormField(
                controller: _priceCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Ціна за одиницю'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pop(
                      context,
                      Product(
                        name: _nameCtrl.text,
                        unit: _unitCtrl.text,
                        quantity: double.tryParse(_qtyCtrl.text) ?? 0,
                        price: double.tryParse(_priceCtrl.text) ?? 0,
                      ),
                    );
                  }
                },
                child: const Text('Додати'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
