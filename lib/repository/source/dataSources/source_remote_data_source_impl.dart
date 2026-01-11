import 'package:injectable/injectable.dart';
import 'package:news_appp/api/api_manager.dart';
import 'package:news_appp/models/SourceResponse.dart';
import 'package:news_appp/repository/source/dataSources/source_remote_data_source.dart';
@Injectable(as:SourceRemoteDataSource )
class SourceRemoteDataSourceImpl implements SourceRemoteDataSource{
  ApiManager apiManager ;
  SourceRemoteDataSourceImpl({required this.apiManager});
  @override
  Future<SourceResponse?> getSources(String categoryId)async {
var response =await apiManager.getSources(categoryId);
return response;
  }
}