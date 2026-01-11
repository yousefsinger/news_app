import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:news_appp/models/category_model.dart';
import 'package:news_appp/utils/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../../../providers/app_theme_provider.dart';

class CategoryFragment extends StatelessWidget {
  CategoryFragment({super.key, required this.onViewAllClicked});

  List<CategoryModel> categoriesList = [];
  Function onViewAllClicked;

  @override
  Widget build(BuildContext context) {
    var themeProvider = Provider.of<AppThemeProvider>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    categoriesList = CategoryModel.getCategoriesList(
        themeProvider.appTheme == ThemeMode.dark ? true : false);

    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: width * 0.03, vertical: height * 0.02),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            AppLocalizations.of(context)!.good_morning,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          SizedBox(height: height * 0.01),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return Container(
                  height: height * 0.25,
                  width: double.infinity,
                  clipBehavior: Clip.hardEdge,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Stack(
                    alignment: index % 2 == 0
                        ? Alignment.bottomRight
                        : Alignment.bottomLeft,
                    children: [
                      Image.asset(
                        categoriesList[index].imagePath,
                        height: double.infinity,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                      Container(
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.03, vertical: height * 0.02),
                        child: ToggleSwitch(
                          customWidths: [width * 0.24, width * 0.11],
                          cornerRadius: 20.0,
                          customWidgets: [
                            Text(
                              'View All',
                              style: Theme.of(context).textTheme.headlineMedium,
                            ),
                            Icon(
                              Icons.arrow_forward_ios_outlined,
                              color: AppColors.whiteColor,
                            )
                          ],
                          activeBgColors: [
                            [Theme.of(context).primaryColor],
                            [AppColors.blackColor]
                          ],
                          activeFgColor: Colors.white,
                          inactiveBgColor: AppColors.grayColor,
                          inactiveFgColor: Colors.white,
                          initialLabelIndex: 1,
                          totalSwitches: 2,
                          radiusStyle: true,
                          animate: true,
                          onToggle: (index1) {
                            onViewAllClicked(categoriesList[index]);
                            print('switched to: $index');
                          },
                        ),
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) =>
                  SizedBox(height: height * 0.015),
              itemCount: categoriesList.length,
            ),
          ),
        ],
      ),
    );
  }
}
