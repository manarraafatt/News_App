import 'package:dio/dio.dart';
import 'package:news_app/models/articles_model.dart';

class NewsServices {
  final Dio dio;

  NewsServices(this.dio);

  Future<List<ArticlesModel>> getNews({required String category}) async {
    try {
      Response response = await dio.get(
        'https://newsapi.org/v2/top-headlines?apiKey=937e0c19111c4643b39414e734c635f6&country=us&category=$category',
      );
      Map<String, dynamic> jsonData = response.data;
      List<dynamic> articles = jsonData["articles"];
      List<ArticlesModel> articleList = [];

      for (var article in articles) {
        ArticlesModel articlesModel = ArticlesModel.fromjson(article);
        articleList.add(articlesModel);
      }

      return articleList;
    } catch (e) {
      return [];
    }
  }
}
