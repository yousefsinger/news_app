import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:news_appp/repository/source/repository/source_repository.dart';
import '../../../models/SourceResponse.dart';
@injectable
class CategoryDetailsViewModel extends ChangeNotifier {
  SourceRepository sourceRepository ;

  List<Source>? sourcesList;
  String? errorMessage;
  CategoryDetailsViewModel({required this.sourceRepository});

  void getSources(String categoryId) async {
    sourcesList = null;
    errorMessage = null;
    notifyListeners();
    try {
      var response = await sourceRepository.getSources(categoryId);
      if (response?.status == 'error') {
        errorMessage = response!.message;
      } else {
        sourcesList = response!.sources;
      }
    } catch (e) {
      errorMessage = 'Error load sources List';
    }
    notifyListeners();
  }
}
