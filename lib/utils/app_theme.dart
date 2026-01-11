import 'package:flutter/material.dart';
import 'package:news_appp/utils/app_styles.dart';

import 'app_colors.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.whiteColor,

      appBarTheme:
        AppBarTheme(centerTitle: true, backgroundColor: AppColors.whiteColor,
          iconTheme: IconThemeData(color: AppColors.blackColor),
        ),
    scaffoldBackgroundColor: AppColors.whiteColor,
    textTheme: TextTheme(
        labelLarge: AppStyles.bold16Black,
        labelMedium: AppStyles.medium14Black,
        headlineMedium: AppStyles.medium20Black,
    ),
    indicatorColor: AppColors.blackColor,
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.blackColor
    )
  );

  static final ThemeData darkTheme = ThemeData(
    primaryColor: AppColors.blackColor,
    appBarTheme:
        AppBarTheme(centerTitle: true, backgroundColor: AppColors.blackColor,
          iconTheme: IconThemeData(color: AppColors.whiteColor),
        ),
    scaffoldBackgroundColor: AppColors.blackColor,
    textTheme: TextTheme(
        labelLarge: AppStyles.bold16White,
        labelMedium: AppStyles.medium14White,
        headlineMedium: AppStyles.medium20White),
    indicatorColor: AppColors.whiteColor,
      bottomSheetTheme: BottomSheetThemeData(
          backgroundColor: AppColors.blackColor
      )

  );
}
