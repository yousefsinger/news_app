import '../utils/asset_manager.dart';

class CategoryModel {
  String id;
  String imagePath;
  String title;

  CategoryModel({
    required this.id,
    required this.imagePath,
    required this.title,
  });

  static List<CategoryModel> getCategoriesList(bool isDark) {
    return [
      CategoryModel(
        id: 'general',
        imagePath: isDark
            ? AssetManager.generalDarkImage
            : AssetManager.generalLightImage,
        title: 'General',
      ),
      CategoryModel(
        id: 'business',
        imagePath: isDark
            ? AssetManager.businessDarkImage
            : AssetManager.businessLightImage,
        title: 'Business',
      ),
      CategoryModel(
        id: 'sports',
        imagePath: isDark
            ? AssetManager.sportsDarkImage
            : AssetManager.sportsLightImage,
        title: 'Sports',
      ),
      CategoryModel(
        id: 'technology',
        imagePath: isDark
            ? AssetManager.technologyDarkImage
            : AssetManager.technologyLightImage,
        title: 'Technology',
      ),
      CategoryModel(
        id: 'health',
        imagePath: isDark
            ? AssetManager.healthDarkImage
            : AssetManager.healthLightImage,
        title: 'Health',
      ),
      CategoryModel(
        id: 'entertainment',
        imagePath: isDark
            ? AssetManager.entertainmentDarkImage
            : AssetManager.entertainmentLightImage,
        title: 'Entertainment',
      ),
      CategoryModel(
        id: 'science',
        imagePath: isDark
            ? AssetManager.scienceDarkImage
            : AssetManager.scienceLightImage,
        title: 'Science',
      ),
    ];
  }
}
