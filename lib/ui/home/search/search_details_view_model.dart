import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';

import '../../../models/NewsResponse.dart';
import '../../../repository/news/repository/news_repository.dart';
@injectable
class SearchDetailsViewModel extends ChangeNotifier {
  NewsRepository newsRepository;

  SearchDetailsViewModel({required this.newsRepository});

  List<News>? newsList;
  List<News>? generalNewsList;
  String? errorMessage;

  void getGeneralNews() async {
    generalNewsList = null;
    newsList = null;
    errorMessage = null;
    notifyListeners();

    try {
      var response = await newsRepository.getGeneralNews();
      if (response?.status == 'error') {
        errorMessage = response?.message;
      } else {
        generalNewsList = response?.articles;
      }
    } catch (e) {
      errorMessage = 'Error load general news';
    }
    notifyListeners();
  }

  void getSearchNews(String query) async {
    generalNewsList = null;
    newsList = null;
    errorMessage = null;
    notifyListeners();

    try {
      var response = await newsRepository.searchNews(query);
      if (response?.status == 'error') {
        errorMessage = response?.message;
      } else {
        newsList = response?.articles;
      }
    } catch (e) {
      errorMessage = 'Error load search news';
    }
    notifyListeners();
  }
}

