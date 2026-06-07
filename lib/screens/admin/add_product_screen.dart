import 'package:flutter/material.dart';

import '../../models/product_model.dart';
import '../../services/product_service.dart';

class AddProductScreen extends StatefulWidget {
  const AddProductScreen({super.key});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _imageController = TextEditingController();

  final ProductService _productService = ProductService();

  bool loading = false;

  Future<void> addProduct() async {
    if (_nameController.text.isEmpty ||
        _priceController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _imageController.text.isEmpty) {
      return;
    }

    setState(() {
      loading = true;
    });

    Product product = Product(
      id: '',
      name: _nameController.text,
      price: _priceController.text,
      description: _descriptionController.text,
      imageUrl: _imageController.text,
    );

    await _productService.addProduct(product);
    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Product Added Successfully")));

    if (!mounted) return;

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Add Product")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(labelText: "Product Name"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: _priceController,
              decoration: const InputDecoration(labelText: "Price"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: "Description"),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: _imageController,
              decoration: const InputDecoration(labelText: "Image URL"),
            ),

            const SizedBox(height: 30),

            loading
                ? const CircularProgressIndicator()
                : ElevatedButton(
                    onPressed: addProduct,
                    child: const Text("Add Product"),
                  ),
          ],
        ),
      ),
    );
  }
}
