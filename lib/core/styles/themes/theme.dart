import 'package:flutter/material.dart';

import '../colors/colors.dart';
import '../typography/text_styles.dart';

class Themes {
  static ThemeData get lightTheme {
    return ThemeData(
      colorScheme: const ColorScheme.light(
        primary: ColorsResources.primaryLight,
        secondary: ColorsResources.secondaryLight,
        surface: ColorsResources.colorsWhite,
        error: ColorsResources.colorsExpense,
        outline: ColorsResources.stroke,
        onPrimary: ColorsResources.colorsWhite,
        onSecondary: ColorsResources.primaryLightWhite,
        onSurface: ColorsResources.greyLight,
      ),
      appBarTheme: AppBarTheme(
        elevation: 0,
        centerTitle: true,
        backgroundColor: ColorsResources.primaryLight,
        foregroundColor: ColorsResources.colorsWhite,
        titleTextStyle: tsTitleSmallSemiBold(ColorsResources.colorsWhite),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: ColorsResources.primaryLight,
        foregroundColor: ColorsResources.colorsWhite,
      ),
      listTileTheme: const ListTileThemeData(
        textColor: ColorsResources.primaryMedium,
      ),
      cardTheme: CardThemeData(
        color: ColorsResources.colorsWhite,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      dividerColor: ColorsResources.stroke,
      scaffoldBackgroundColor: ColorsResources.primaryLightWhite,
      cardColor: ColorsResources.colorsWhite,
      shadowColor: ColorsResources.colorsShadowLight,
      textTheme: _textTheme(ColorsResources.primaryMedium),
      brightness: Brightness.light,
      useMaterial3: true,
    );
  }

  static TextTheme _textTheme(Color textColor) {
    return TextTheme(
      displayLarge: tsDisplayLargeMedium(textColor).copyWith(color: textColor),
      displayMedium: tsDisplayMediumMedium(textColor)
          .copyWith(color: textColor),
      displaySmall: tsDisplaySmallMedium(textColor).copyWith(color: textColor),
      headlineLarge: tsHeadlineLargeMedium(textColor)
          .copyWith(color: textColor),
      headlineMedium: tsHeadlineMediumMedium(textColor)
          .copyWith(color: textColor),
      headlineSmall: tsHeadlineSmallMedium(textColor)
          .copyWith(color: textColor),
      titleLarge: tsTitleLargeMedium(textColor).copyWith(color: textColor),
      titleMedium: tsTitleMediumMedium(textColor).copyWith(color: textColor),
      titleSmall: tsTitleSmallMedium(textColor).copyWith(color: textColor),
      bodyLarge: tsBodyLargeMedium(textColor).copyWith(color: textColor),
      bodyMedium: tsBodyMediumMedium(textColor).copyWith(color: textColor),
      bodySmall: tsBodySmallMedium(textColor).copyWith(color: textColor),
      labelLarge: tsLabelLargeMedium(textColor).copyWith(color: textColor),
      labelMedium: tsLabelMediumMedium(textColor).copyWith(color: textColor),
      labelSmall: tsLabelSmallMedium(textColor).copyWith(color: textColor),
    );
  }
}
