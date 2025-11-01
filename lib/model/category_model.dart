import 'package:news_app/utils/assets_manager.dart';

class CategoryModel{
  String imagePath;
  String title;
  String id;
  CategoryModel({
    required this.imagePath,
    required this.title,
    required this.id
  });
  //business entertainment general health science sports technology
static List<CategoryModel> getCategory(bool isDark){
  return [
    CategoryModel(
      imagePath: isDark?AssetsManger.generalDark:AssetsManger.general,
      title: 'General',
      id: 'general'),
    CategoryModel(
        imagePath: isDark?AssetsManger.businessDark: AssetsManger.business,
        title: 'Business',
        id: 'business'),
    CategoryModel(
        imagePath: isDark?AssetsManger.entertainmentDark: AssetsManger.entertainment,
        title: 'Entertainment',
        id: 'entertainment'),
    CategoryModel(
        imagePath:isDark? AssetsManger.healthDark:  AssetsManger.health,
        title: 'Health',
        id: 'health'),
    CategoryModel(
        imagePath:  isDark?AssetsManger.scienceDark:  AssetsManger.science,
        title: 'Science',
        id: 'science'),

    CategoryModel(
        imagePath: isDark?AssetsManger.technologyDark: AssetsManger.technology,
        title: 'Technology',
        id: 'technology'),
    CategoryModel(
        imagePath:  isDark?AssetsManger.sportsDark:AssetsManger.sports,
        title: 'Sports',
        id: 'sports'),
  ];
}
}