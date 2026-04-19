import 'dart:convert';
import 'package:btlt10/bai6/utils/app_constant.dart';
import 'package:http/http.dart' as http;

class ProductService {
  static Future<List<dynamic>> getAllProducts() async {
    final url = Uri.parse('${AppConstant.baseUrl}/products');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded is List) {
        return decoded;
      }
      return decoded['products'] ?? [];
    } else {
      throw Exception('Lỗi API Get Products: ${response.statusCode}');
    }
  }
}
