import 'package:news_appp/models/NewsResponse.dart';

abstract class NewsRepository{
Future<NewsResponse?>  getNews(String sourceId);
Future<NewsResponse?> getGeneralNews();
Future<NewsResponse?> searchNews(String query);
}