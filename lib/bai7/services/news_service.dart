import 'dart:convert';
import 'package:btlt10/bai7/utils/app_constant.dart';
import 'package:http/http.dart' as http;

class NewsService {
  static Future<List<dynamic>> getNews() async {
    await Future.delayed(const Duration(seconds: 1));
    
    final url = Uri.parse('${AppConstant.baseUrl}/news');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);
      if (decoded is List) {
        decoded.shuffle();
        return decoded;
      }
      return [];
    } else {
      throw Exception('Lỗi API Get News: ${response.statusCode}');
    }
  }
}
