import 'package:flutter/material.dart';
import 'package:news_app/model/category_model.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:provider/provider.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../provider/app_theme_provider.dart';
import '../../utils/app_color.dart';

class CategoryFragment extends StatelessWidget {
  List<CategoryModel> categoryList = [];
  Function onViewAll;
  CategoryFragment({required this.onViewAll});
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
                    alignment: index%2==0? Alignment.bottomRight: Alignment.bottomLeft,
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
                        top: 12,
                        right: index % 2 == 0 ? 16 : null,
                        left: index % 2 != 0 ? 16 : null,
                        child: Text(
                          isDark?
                          category.title:'',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,

                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ToggleSwitch(
                          minWidth: 90.0,
                          cornerRadius: 20.0,
                          activeBgColors: isDark
                              ? [
                            [Colors.grey],
                            [AppColor.DarkBlueColor],

                          ]
                              : [
                            [Colors.grey],
                            [Colors.black],
                          ],
                          activeFgColor: Colors.white,
                          inactiveBgColor: Colors.grey,
                          inactiveFgColor: Colors.white,
                          initialLabelIndex: 1,
                          totalSwitches: 2,

                          customWidgets: [

                            Center(
                              child: Text(
                                'View All',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),


                            Center(
                              child: Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ],
                          radiusStyle: true,
                          onToggle: (index1) {
                            onViewAll(categoryList[index]);
                           },
                        ),
                      )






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
