import 'package:news_appp/models/NewsResponse.dart';

abstract class NewsOfflineDataSource{
Future<NewsResponse?>  getNews(String sourceId);
void saveNews(NewsResponse? newsResponse,String sourceId);
Future<NewsResponse?> getGeneralNews();
void saveGeneralNews(NewsResponse? newsResponse);
Future<NewsResponse?> searchNews(String query);
}