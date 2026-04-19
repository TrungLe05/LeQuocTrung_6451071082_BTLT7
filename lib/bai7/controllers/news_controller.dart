import 'package:btlt10/bai7/models/news.dart';
import 'package:btlt10/bai7/services/news_service.dart';

class NewsController {
  Future<List<News>> getNews() async {
    try {
      final jsonList = await NewsService.getNews();
      return jsonList.map((e) => News.fromMap(e)).toList();
    } catch (e) {
      print('Lỗi getNews: $e');
      return [];
    }
  }
}
