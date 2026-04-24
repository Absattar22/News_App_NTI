import 'package:dio/dio.dart';
import 'package:cubit/data/models/article_model.dart';

class NewsService {
  final Dio _dio = Dio(BaseOptions(baseUrl: 'https://newsapi.org/v2/'));

  Future<List<Article>> fetchNews({String category = 'sports'}) async {
    try {
      final result = await _dio.get(
        'top-headlines',
        queryParameters: {
          'category': category,
          'apiKey': '',
        },
      );

      final article = Model.fromJson(result.data);

      return article.articles;
    } on DioException catch (e) {
      throw Exception('Failed to load news: ${e.message}');
    } catch (e) {
      throw Exception('Something went wrong: $e');
    }
  }
}
