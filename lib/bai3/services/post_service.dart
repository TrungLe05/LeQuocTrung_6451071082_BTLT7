import 'dart:convert';

import 'package:btlt10/bai3/utils/app_constant.dart';
import 'package:http/http.dart' as http;

class PostService {
  static Future<dynamic> getAllPosts() async {
    final url = Uri.parse(AppConstant.baseUrl + "/post");
    print(url);
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error Api: ${response.statusCode}");
    }
  }

  static Future<void> createPost(Map<String, dynamic> data) async {
    final response = await http.post(
      Uri.parse(AppConstant.baseUrl + "/post"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(data),
    );
    print("Status: ${response.statusCode}");
    print("Body: ${response.body}");
    print("Request body: ${jsonEncode(data)}");
    if (response.statusCode != 201) {
      throw Exception("Create post failed");
    }
  }
}
