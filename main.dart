import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class Product {
  final String name;
  final double price;
  final String image;
  const Product(this.name, this.price, this.image);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final products = const [
    Product("Laptop", 50000, "https://via.placeholder.com/80"),
    Product("Headphones", 2500, "https://via.placeholder.com/80"),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Product List")),
        body: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, i) {
            final p = products[i];
            return Card(
              child: ListTile(
                leading: Image.network(p.image),
                title: Text(p.name),
                subtitle: Text("₹${p.price}"),
              ),
            );
          },
        ),
      ),
    );
  }
}
