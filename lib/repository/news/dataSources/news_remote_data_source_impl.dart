import 'package:injectable/injectable.dart';
import 'package:news_appp/api/api_manager.dart';
import 'package:news_appp/models/NewsResponse.dart';
import 'package:news_appp/repository/news/dataSources/news_remote_data_source.dart';
@Injectable(as: NewsRemoteDataSource)
class NewsRemoteDataSourceImpl implements NewsRemoteDataSource{
  ApiManager apiManager ;
  NewsRemoteDataSourceImpl({required this.apiManager});
  @override
  Future<NewsResponse?> getNews(String sourceId)async {
   var response =await apiManager.getNewsBySourceId(sourceId);
   return response ;
  }
  @override
  Future<NewsResponse?> getGeneralNews() async{
    var response =await apiManager.getGeneralNews();
    return response ;
  }

  @override
  Future<NewsResponse?> searchNews(String query)async {
    var response =await apiManager.searchNews(query);
    return response ;
  }
}