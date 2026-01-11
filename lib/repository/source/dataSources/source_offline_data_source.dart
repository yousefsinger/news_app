
import 'package:news_appp/models/SourceResponse.dart';
//todo:online
abstract class SourceOfflineDataSource{
  Future<SourceResponse?>getSources(String categoryId);
  void saveSources(SourceResponse? sourceResponses,String categoryId);
}