import 'package:flutter/material.dart';
import 'package:islami_projjject/common/app_colors.dart';

class AppTheme {
  static final ThemeData darkTheme=ThemeData(
    scaffoldBackgroundColor: Colors.transparent,
   bottomNavigationBarTheme: BottomNavigationBarThemeData(
    selectedItemColor: AppColors.whiteColor,
    unselectedItemColor: AppColors.blackColor,
   // showUnselectedLabels: true,
  
   ),
    //canvasColor: AppColors.PrimaryColor,

  );
}