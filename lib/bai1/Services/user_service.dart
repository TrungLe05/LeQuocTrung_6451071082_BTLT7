import 'dart:convert';

import 'package:btlt10/bai1/utils/app_constant.dart';
import 'package:http/http.dart' as http;

class UserService{
  static Future<dynamic> getListUser(String endpoint) async {
    final url = Uri.parse(AppConstant.baseUrl + endpoint);

    final response = await http.get(url);

    if(response.statusCode == 200){
      return jsonDecode(response.body);
    }else{
      throw Exception("Api Error: ${response.statusCode}");
    }
  }
}