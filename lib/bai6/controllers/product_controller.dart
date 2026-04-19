import 'package:btlt10/bai6/models/product.dart';
import 'package:btlt10/bai6/services/product_service.dart';

class ProductController {
  Future<List<Product>> getAllProducts() async {
    try {
      final jsonList = await ProductService.getAllProducts();
      return jsonList.map((e) => Product.fromMap(e)).toList();
    } catch (e) {
      print('Lỗi getAllProducts: $e');
      return [];
    }
  }
}
