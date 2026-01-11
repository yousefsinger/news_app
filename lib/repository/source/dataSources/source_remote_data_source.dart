
import 'package:news_appp/models/SourceResponse.dart';
//todo:online
abstract class SourceRemoteDataSource{
  Future<SourceResponse?>getSources(String categoryId);
}