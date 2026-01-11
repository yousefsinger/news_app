import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:news_appp/models/NewsResponse.dart';
import 'package:news_appp/repository/news/dataSources/news_offline_data_source.dart';
@Injectable(as:NewsOfflineDataSource  )
class NewsOfflineDataSourceImpl implements NewsOfflineDataSource{
  @override
  Future<NewsResponse?> getGeneralNews() async{
  var box =await Hive.openBox('general');
  var generalNews =box.get('general');
  return generalNews;

  }

  @override
  Future<NewsResponse?> getNews(String sourceId) async{
   var box =await Hive.openBox('newsTab');
   var newsTab =box.get(sourceId);
   return newsTab;
  }

  @override
  void saveGeneralNews(NewsResponse? newsResponse) async{
    var box =await Hive.openBox('general');
    box.put('general', newsResponse);
    box.close();

  }

  @override
  void saveNews(NewsResponse? newsResponse,String sourceId) async{
    var box =await Hive.openBox('newsTab');
    box.put(sourceId, newsResponse);
    box.close();
  }

  @override
  Future<NewsResponse?> searchNews(String query) {
    // TODO: implement searchNews
    throw UnimplementedError();
  }

}