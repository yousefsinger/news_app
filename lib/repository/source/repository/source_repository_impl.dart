import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:injectable/injectable.dart';
import 'package:news_appp/models/SourceResponse.dart';
import 'package:news_appp/repository/source/dataSources/source_offline_data_source.dart';
import 'package:news_appp/repository/source/dataSources/source_remote_data_source.dart';
import 'package:news_appp/repository/source/repository/source_repository.dart';
@Injectable(as: SourceRepository)
class SourceRepositoryImpl implements SourceRepository {
  SourceRemoteDataSource sourceRemoteDataSource;
  SourceOfflineDataSource sourceOfflineDataSource;

  SourceRepositoryImpl(
      {required this.sourceRemoteDataSource,
      required this.sourceOfflineDataSource});

  @override
  Future<SourceResponse?> getSources(String categoryId) async {
    final List<ConnectivityResult> connectivityResult =
        await Connectivity().checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.mobile) ||
        connectivityResult.contains(ConnectivityResult.wifi)) {
      // todo: internet => remote ds
      var sourceResponse = await sourceRemoteDataSource.getSources(categoryId);
      // todo:sava sources
      sourceOfflineDataSource.saveSources(sourceResponse,categoryId);
      return sourceResponse;
    } else {
      // todo: no internet => offline ds
      var sourceResponse = await sourceOfflineDataSource.getSources(categoryId);
      return sourceResponse;
    }
  }
}
