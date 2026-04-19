import 'dart:convert';

import 'package:btlt10/bai2/utils/app_constant.dart';
import 'package:http/http.dart' as http;
class ProductService {

  static Future<dynamic> getProducts(String endpoint) async {
    final url = Uri.parse(AppConstant.baseUrl + endpoint);

    final response = await http.get(url);
    if(response.statusCode == 200){
      return jsonDecode(response.body);
    }else{
      throw Exception("Error: ${response.statusCode}");
    }

  }

  
}