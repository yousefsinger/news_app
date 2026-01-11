import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:injectable/injectable.dart';
import 'package:news_appp/api/api_constant.dart';
import 'package:news_appp/api/end_points.dart';
import 'package:news_appp/models/NewsResponse.dart';
import 'package:news_appp/models/SourceResponse.dart';
@singleton
class ApiManager {
   Future<SourceResponse?> getSources(String categoryId) async {
    Uri url = Uri.https(ApiConstant.baseUrl, EndPoints.sourceApi, {
      'apiKey': ApiConstant.apiKey,
      'category': categoryId,
    });
    try {
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return SourceResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

   Future<NewsResponse?> getNewsBySourceId(
      String sourceId) async {
    Uri url = Uri.https(ApiConstant.baseUrl, EndPoints.newsApi, {
      'apiKey': ApiConstant.apiKey,
      'sources': sourceId,
    });
    try {
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NewsResponse.fromJson(json);
      // NewsResponse.fromJson(jsonDecode(response.body));
    } catch (e) {
      // TODO
      rethrow;
    }
  }

   Future<NewsResponse?> getGeneralNews() async {
    Uri url = Uri.https(ApiConstant.baseUrl, EndPoints.topHeadlinesApi, {
      'apiKey': ApiConstant.apiKey,
      'category': 'general',
      'country': 'us',

    });

    try {
      var response = await http.get(url);
      var json = jsonDecode(response.body);
      return NewsResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }

   Future<NewsResponse?> searchNews(String query) async {
    Uri url = Uri.https(ApiConstant.baseUrl, EndPoints.newsApi, {
      'apiKey': ApiConstant.apiKey,
      'q': query,
      // 'page': page.toString(),
      // 'pageSize': '20',
    });
    try {
      var response = await http.get(url);
      var responseBody = response.body;
      var json = jsonDecode(responseBody);
      return NewsResponse.fromJson(json);
    } catch (e) {
      rethrow;
    }
  }
}
