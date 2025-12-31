// ignore_for_file: file_names
// ignore_for_file: unnecessary_import
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'Product.dart';
import 'OrderPage.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title), centerTitle: true),

      body: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Hero(
              tag: product.imageUrl,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  product.imageUrl,
                  height: 220,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context, 
                    MaterialPageRoute(
                      builder: (_) => OrderPage(productTitle: product.title),
                    ),
                  );
                },
                child: const Text('Purchase'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
