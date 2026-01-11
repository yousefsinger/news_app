import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:news_appp/models/NewsResponse.dart';
import 'package:news_appp/repository/news/dataSources/news_offline_data_source.dart';
import 'package:news_appp/repository/news/repository/news_repository.dart';

import '../dataSources/news_remote_data_source.dart';

@Injectable(as: NewsRepository)
class NewsRepositoryImpl implements NewsRepository {
  NewsRemoteDataSource newsRemoteDataSource;
  NewsOfflineDataSource newsOfflineDataSource;

  NewsRepositoryImpl({required this.newsRemoteDataSource,required this.newsOfflineDataSource});

  @override
  Future<NewsResponse?> getNews(String sourceId) async {
    final List<ConnectivityResult> connectivityResult =
        await Connectivity().checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.mobile) ||
        connectivityResult.contains(ConnectivityResult.wifi)) {
      var newsResponse =await newsRemoteDataSource.getNews(sourceId);
      newsOfflineDataSource.saveNews(newsResponse, sourceId);
      return newsResponse;
    }else {
      var newsResponse =await newsOfflineDataSource.getNews(sourceId);
      return newsResponse;
    }
  }

  @override
  Future<NewsResponse?> getGeneralNews() async{
    final List<ConnectivityResult> connectivityResult =
        await Connectivity().checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.mobile) ||
        connectivityResult.contains(ConnectivityResult.wifi)) {
      var newsResponse =await newsRemoteDataSource.getGeneralNews();
      newsOfflineDataSource.saveGeneralNews(newsResponse);
      return newsResponse;
    }else {
      var newsResponse =await newsOfflineDataSource.getGeneralNews();
      return newsResponse;
    }
  }

  @override
  Future<NewsResponse?> searchNews(String query) {
    return newsRemoteDataSource.searchNews(query);
  }
}
