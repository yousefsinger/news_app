// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../api/api_manager.dart' as _i1047;
import '../repository/news/dataSources/news_offline_data_source.dart' as _i635;
import '../repository/news/dataSources/news_offline_data_source_impl.dart'
    as _i917;
import '../repository/news/dataSources/news_remote_data_source.dart' as _i431;
import '../repository/news/dataSources/news_remote_data_source_impl.dart'
    as _i105;
import '../repository/news/repository/news_repository.dart' as _i251;
import '../repository/news/repository/news_repositrory_impl.dart' as _i916;
import '../repository/source/dataSources/source_offline_data_source.dart'
    as _i399;
import '../repository/source/dataSources/source_offline_data_source_impl.dart'
    as _i626;
import '../repository/source/dataSources/source_remote_data_source.dart'
    as _i918;
import '../repository/source/dataSources/source_remote_data_source_impl.dart'
    as _i919;
import '../repository/source/repository/source_repository.dart' as _i1033;
import '../repository/source/repository/source_repository_impl.dart' as _i975;
import '../ui/home/category/categort_details_view_model.dart' as _i887;
import '../ui/home/news/news_widget_view_model.dart' as _i878;
import '../ui/home/search/search_details_view_model.dart' as _i385;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.singleton<_i1047.ApiManager>(() => _i1047.ApiManager());
    gh.factory<_i399.SourceOfflineDataSource>(
        () => _i626.SourceOfflineDataSourceImpl());
    gh.factory<_i918.SourceRemoteDataSource>(() =>
        _i919.SourceRemoteDataSourceImpl(apiManager: gh<_i1047.ApiManager>()));
    gh.factory<_i431.NewsRemoteDataSource>(() =>
        _i105.NewsRemoteDataSourceImpl(apiManager: gh<_i1047.ApiManager>()));
    gh.factory<_i635.NewsOfflineDataSource>(
        () => _i917.NewsOfflineDataSourceImpl());
    gh.factory<_i1033.SourceRepository>(() => _i975.SourceRepositoryImpl(
          sourceRemoteDataSource: gh<_i918.SourceRemoteDataSource>(),
          sourceOfflineDataSource: gh<_i399.SourceOfflineDataSource>(),
        ));
    gh.factory<_i251.NewsRepository>(() => _i916.NewsRepositoryImpl(
          newsRemoteDataSource: gh<_i431.NewsRemoteDataSource>(),
          newsOfflineDataSource: gh<_i635.NewsOfflineDataSource>(),
        ));
    gh.factory<_i878.NewsWidgetViewModel>(() =>
        _i878.NewsWidgetViewModel(newsRepository: gh<_i251.NewsRepository>()));
    gh.factory<_i385.SearchDetailsViewModel>(() => _i385.SearchDetailsViewModel(
        newsRepository: gh<_i251.NewsRepository>()));
    gh.factory<_i887.CategoryDetailsViewModel>(() =>
        _i887.CategoryDetailsViewModel(
            sourceRepository: gh<_i1033.SourceRepository>()));
    return this;
  }
}
