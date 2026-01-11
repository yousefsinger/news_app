import 'package:news_appp/models/NewsResponse.dart';

abstract class NewsRemoteDataSource{
Future<NewsResponse?>  getNews(String sourceId);
Future<NewsResponse?> getGeneralNews();
Future<NewsResponse?> searchNews(String query);
}