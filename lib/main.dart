import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Product {
  String name;
  double price;
  String category;

  Product({required this.name, required this.price, required this.category});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Product> productList = [
    Product(name: "iPhone 15", price: 79999, category: "Electronics"),
    Product(name: "Samsung Galaxy S24", price: 69999, category: "Electronics"),
    Product(name: "Nike Air Max", price: 12999, category: "Footwear"),
    Product(name: "Levi's Jeans", price: 4999, category: "Clothing"),
    Product(name: "Dell Laptop", price: 54999, category: "Electronics"),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flipkart Product Catalog",
      home: Scaffold(
        appBar: AppBar(
          title: Text('Flipkart Product Catalog'),
          backgroundColor: const Color.fromARGB(255, 255, 94, 0),
        ),
        body: ListView.builder(
          itemCount: productList.length,
          itemBuilder: (context, index) {
            final product = productList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    child: Text(product.name[0]),
                  ),
                  title: Text(product.name),
                  subtitle: Text('Category: ${product.category}, Price: ₹${product.price}'),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text('Product Added'),
                          content: Text("${product.name} has been added to your cart! 🛒"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text('OK'),
                            ),
                          ],
                        ),
                      );
                    },
                    child: Text('Add to Cart'),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${product.name} (${product.category}) selected"),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
