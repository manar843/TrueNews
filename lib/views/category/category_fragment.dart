import 'package:flutter/material.dart';
import 'package:news_app/model/category_model.dart';
import 'package:provider/provider.dart';

import '../../provider/app_theme_provider.dart';

class CategoryFragment extends StatelessWidget {
  List<CategoryModel> categoryList = [];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<AppThemeProvider>(context);
    final isDark = themeProvider.themeMode == ThemeMode.dark;
    categoryList = CategoryModel.getCategory(isDark);
    var sizeScreen = MediaQuery.of(context).size;
    final cardTheme = Theme.of(context).cardTheme;

    return Container(

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
           
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'All topics under one roof\nPolitics, business, tech, sports',
              style: Theme.of(context).textTheme.labelMedium
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              itemCount: categoryList.length,
              separatorBuilder: (context, index) =>
                  SizedBox(height: sizeScreen.height * .02),
              itemBuilder: (context, index) {
                final category = categoryList[index];
                return Container(
                  margin:   EdgeInsets.all(6),
                  padding: EdgeInsets.all(5),
                  height: sizeScreen.height * 0.22,
                  decoration: ShapeDecoration(
                    color: cardTheme.color,
                    shape:
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                    shadows: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 6,
                        offset: Offset(2, 4),
                      )
                    ],
                  ),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          category.imagePath,
                          width: double.infinity,
                          height: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.6),
                              Colors.transparent
                            ],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 12,
                        left: 16,
                        child: Text(
                          category.title,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
