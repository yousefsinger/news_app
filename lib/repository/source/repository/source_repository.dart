import 'package:news_appp/models/SourceResponse.dart';

abstract class SourceRepository {
  Future<SourceResponse?>getSources(String categoryId);
}