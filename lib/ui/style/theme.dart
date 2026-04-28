import 'package:flutter/material.dart';
import 'colors.dart';

abstract class AppTheme {
  static ThemeData appTheme = ThemeData.light().copyWith(
    scaffoldBackgroundColor: AppColors.p3,
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ButtonStyle(
        elevation: WidgetStatePropertyAll(5),
        foregroundColor: WidgetStatePropertyAll(AppColors.p4),
        backgroundColor: WidgetStateProperty.fromMap({
          WidgetState.pressed: AppColors.p1,
          WidgetState.hovered: AppColors.p3,
          WidgetState.disabled: AppColors.t1,
          WidgetState.any: AppColors.p1,
        }),
      ),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(color: AppColors.p1, fontSize: 16),
      labelMedium: TextStyle(color: AppColors.p1, fontSize: 16),
      titleMedium: TextStyle(
        color: AppColors.p1,
        fontSize: 16,
        fontWeight: FontWeight.bold,
      ),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.p2,
      titleTextStyle: TextStyle(color: AppColors.p4, fontSize: 20),
      contentTextStyle: TextStyle(color: AppColors.p3),
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.p2,
      titleTextStyle: TextStyle(color: AppColors.p4, fontSize: 20),
    ),
  );
}
