import 'package:hive/hive.dart';
import 'package:injectable/injectable.dart';
import 'package:news_appp/models/SourceResponse.dart';
import 'package:news_appp/repository/source/dataSources/source_offline_data_source.dart';
@Injectable(as: SourceOfflineDataSource)
class SourceOfflineDataSourceImpl implements SourceOfflineDataSource{
  @override
  Future<SourceResponse?> getSources(String categoryId)async {
 // todo: read sources
     var box =await Hive.openBox('SourcesTab');
     var sourceTab = SourceResponse.fromJson(box.get(categoryId));
     return sourceTab;

  }

  @override
  void saveSources(SourceResponse? sourceResponses,String categoryId) async{
    //todo: sava data ==>write
    var box =await Hive.openBox('SourcesTab');
   await box.put(categoryId, sourceResponses?.toJson());
   await box.close();
  }


}