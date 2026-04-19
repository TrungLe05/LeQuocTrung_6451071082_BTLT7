import 'package:btlt10/bai2/models/Product.dart';
import 'package:flutter/material.dart';

class ProductDetailCard extends StatelessWidget {
  final Product product;
  const ProductDetailCard ({super.key, required this.product});
  @override
  Widget build(BuildContext context) {
    
    return Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // 🔹 Title
            Text(
              product.title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10),

            // 🔹 Description
            Text(
              product.description,
              style: TextStyle(fontSize: 14),
            ),

            SizedBox(height: 12),

            // 🔹 Price
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                "\$${product.price.toStringAsFixed(2)}",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),
            ),

            SizedBox(height: 10),

            // 🔹 Close button
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Close"),
              ),
            ),
          ],
        )
    );
  }
}