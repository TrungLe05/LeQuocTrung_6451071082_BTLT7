import 'package:btlt10/bai2/models/Product.dart';
import 'package:btlt10/bai2/services/product_service.dart';
import 'package:btlt10/bai2/utils/app_constant.dart';

class ProductController {
  
  Future<List<Product>> getProducts() async {
    final data = await ProductService.getProducts(AppConstant.productEndpoint);

    return (data as List)
    .map((d) => Product.fromMap(d))
    .toList();
  }
}
