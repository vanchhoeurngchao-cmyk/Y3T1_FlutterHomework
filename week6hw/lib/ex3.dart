import 'package:flutter/material.dart';

enum Product {
  dart('Dart', 'the best object language', 'assets/ex3/dart.png'),
  flutter('Flutter', 'the best mobile widget library', 'assets/ex3/flutter.png'),
  firebase('Firebase', 'the best cloud database', 'assets/ex3/firebase.png');

  final String title;
  final String description;
  final String imagePath;

  const Product(this.title, this.description, this.imagePath);
}

class ProductCard extends StatelessWidget {
  final Product product;
  const ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(8)
      ),
      child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 80,
              height: 80,
              child: Image.asset(product.imagePath),
            ),

            SizedBox(height: 16),

            Text(
              product.title,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 8),

            Text(
              product.description,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        )
      ),
    );
  }
}

void main(){
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.blue,
        body: Column(
          children: const [
            ProductCard(product: Product.dart),
            SizedBox(height: 16),
            ProductCard(product: Product.flutter),
            SizedBox(height: 16),
            ProductCard(product: Product.firebase),
          ],
        )
      )
    ),
  );
}