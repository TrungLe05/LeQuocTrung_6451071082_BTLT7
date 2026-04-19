import 'package:btlt10/bai2/controller/product_controller.dart';
import 'package:btlt10/bai2/models/Product.dart';
import 'package:btlt10/bai2/views/product_detail_card.dart';
import 'package:flutter/material.dart';

class ProductListView extends StatelessWidget {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = ProductController();
    return Scaffold(
      appBar: AppBar(
        title: Text('Product List 6451071082 - Lê Quốc Trung'),
        centerTitle: true,
      ),
      body: FutureBuilder<List<Product>>(
        future: controller.getProducts(),
        builder: (builder, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final products = snapshot.data!;

          return ListView.builder(
            itemCount: products.length,
            itemBuilder: (context, index) {
              final product = products[index];

              return Card(
                margin: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: ListTile(
                  title: Text(
                    product.title,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  trailing: Text(
                    "\$${product.price.toStringAsFixed(2)}",
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Scaffold(
                          appBar: AppBar(title: Text("Product Detail")),
                          body: ProductDetailCard(product: product),
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
