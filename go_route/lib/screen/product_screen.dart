import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ProductScreen extends StatelessWidget {
  final String productId;

  const ProductScreen({super.key, required this.productId});  // Add const constructor

  @override
  Widget build(BuildContext context) {
    final Map<String, Map<String, String>> products = {
      '1': {'name': 'Laptop', 'price': '\shs 2,000,000', 'description': 'High-performance laptop'},
      '2': {'name': 'Smartphone', 'price': '\shs 700,000', 'description': 'Latest smartphone'},
      '3': {'name': 'Headphones', 'price': '\shs 70,000', 'description': 'Noise-cancelling'},
      '4': {'name': 'Smart Watch', 'price': '\shs 450,000', 'description': 'Fitness tracker'},
      '5': {'name': 'Tablet', 'price': '\shs 500,000', 'description': 'Portable tablet'},
    };

    final product = products[productId] ?? {
      'name': 'Unknown',
      'price': 'N/A',
      'description': 'Product not found'
    };

    return Scaffold(
      appBar: AppBar(
        title: Text('Product ${product['name']}'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Product ID: $productId',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              product['name']!,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              product['price']!,
              style: const TextStyle(fontSize: 20, color: Colors.green),
            ),
            const SizedBox(height: 10),
            Text(product['description']!),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                context.pop();
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}