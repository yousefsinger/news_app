import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:news_appp/repository/news/repository/news_repository.dart';

import '../../../models/NewsResponse.dart';
@injectable
class NewsWidgetViewModel extends ChangeNotifier{
  NewsRepository newsRepository ;
  // todo :hold data -handle logic
  List<News>? newsList;
  String? errorMessage;
  NewsWidgetViewModel({required this.newsRepository});
  void getNews(String sourceId)async {
    newsList =null;
    errorMessage =null;
    notifyListeners();
    try {
      var response =await newsRepository.getNews(sourceId);
      if(response!.status =='error'){
        errorMessage =response.message ;
      }else{
        newsList =response.articles;
      }
    } catch (e) {
      // TODO
      errorMessage ='Error loading news';
    }
    notifyListeners();
  }
}