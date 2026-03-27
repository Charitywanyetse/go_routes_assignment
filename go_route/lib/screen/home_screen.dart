import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  // Add this constructor
  const HomeScreen({super.key});
  
  // Products for Exercise 2
  final List<Map<String, String>> products = const [
    {'id': '1', 'name': 'Laptop', 'price': '\shs 2,000,000'},
    {'id': '2', 'name': 'Smartphone', 'price': '\shs 700,000'},
    {'id': '3', 'name': 'Headphones', 'price': '\shs 70,000'},
    {'id': '4', 'name': 'Smart Watch', 'price': '\shs 450,000'},
    {'id': '5', 'name': 'Tablet', 'price': '\shs 500,000'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          // Logout button (Exercise 3)
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              AuthService.isLoggedIn = false;
              context.go('/login');
            },
            tooltip: 'Logout',
          ),
        ],
      ),
      body: ListView(
        children: [
          // Section for Exercise 1
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade200,
            child: const Text(
              'Exercise 1: Basic Navigation',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('About'),
            onTap: () {
              context.go('/about');
            },
          ),
          ListTile(
            leading: const Icon(Icons.contact_mail),
            title: const Text('Contact'),
            onTap: () {
              context.go('/contact');
            },
          ),
          
          const Divider(),
          
          // Section for Exercise 2
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.grey.shade200,
            child: const Text(
              'Exercise 2: Path Parameters & Query Strings',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          // Product list with path parameters
          ...products.map((product) => ListTile(
            leading: const Icon(Icons.shopping_bag),
            title: Text(product['name']!),
            subtitle: Text(product['price']!),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              // Navigate to product with path parameter
              context.push('/product/${product['id']}');
            },
          )),
          
          // Search with query string (Bonus)
          ListTile(
            leading: const Icon(Icons.search),
            title: const Text('Search Products'),
            subtitle: const Text('Try: /search?q=laptop'),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              // Navigate to search with example query
              context.push('/search?q=laptop');
            },
          ),
        ],
      ),
    );
  }
}