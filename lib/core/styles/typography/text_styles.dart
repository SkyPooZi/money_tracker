import 'package:flutter/material.dart';

double figmaFontSize(int fontSize) {
  return fontSize * 1.1;
}

TextStyle customTextStyle(Color color, FontWeight fontWeight, int fontSize) {
  return TextStyle(
    fontFamily: 'Poppins',
    color: color,
    fontWeight: fontWeight,
    fontSize: figmaFontSize(fontSize),
  );
}

TextStyle tsDisplayLargeRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 34);

TextStyle tsDisplayLargeMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 34);

TextStyle tsDisplayLargeSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 34);

TextStyle tsDisplayLargeBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 34);

TextStyle tsDisplayMediumRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 32);

TextStyle tsDisplayMediumMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 32);

TextStyle tsDisplayMediumSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 32);

TextStyle tsDisplayMediumBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 32);

TextStyle tsDisplaySmallRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 30);

TextStyle tsDisplaySmallMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 30);

TextStyle tsDisplaySmallSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 30);

TextStyle tsDisplaySmallBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 30);

// Headline Text Styles
TextStyle tsHeadlineLargeRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 28);

TextStyle tsHeadlineLargeMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 28);

TextStyle tsHeadlineLargeSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 28);

TextStyle tsHeadlineLargeBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 28);

TextStyle tsHeadlineMediumRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 26);

TextStyle tsHeadlineMediumMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 26);

TextStyle tsHeadlineMediumSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 26);

TextStyle tsHeadlineMediumBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 26);

TextStyle tsHeadlineSmallRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 24);

TextStyle tsHeadlineSmallMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 24);

TextStyle tsHeadlineSmallSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 24);

TextStyle tsHeadlineSmallBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 24);

// Title Text Styles
TextStyle tsTitleLargeRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 22);

TextStyle tsTitleLargeMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 22);

TextStyle tsTitleLargeSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 22);

TextStyle tsTitleLargeBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 22);

TextStyle tsTitleMediumRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 20);

TextStyle tsTitleMediumMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 20);

TextStyle tsTitleMediumSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 20);

TextStyle tsTitleMediumBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 20);

TextStyle tsTitleSmallRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 18);

TextStyle tsTitleSmallMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 18);

TextStyle tsTitleSmallSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 18);

TextStyle tsTitleSmallBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 18);

// Body Text Styles
TextStyle tsBodyLargeRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 16);

TextStyle tsBodyLargeMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 16);

TextStyle tsBodyLargeSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 16);

TextStyle tsBodyLargeBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 16);

TextStyle tsBodyMediumRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 14);

TextStyle tsBodyMediumMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 14);

TextStyle tsBodyMediumSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 14);

TextStyle tsBodyMediumBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 14);

TextStyle tsBodySmallRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 12);

TextStyle tsBodySmallMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 12);

TextStyle tsBodySmallSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 12);

TextStyle tsBodySmallBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 12);

// Label Text Styles
TextStyle tsLabelLargeRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 10);

TextStyle tsLabelLargeMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 10);

TextStyle tsLabelLargeSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 10);

TextStyle tsLabelLargeBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 10);

TextStyle tsLabelMediumRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 8);

TextStyle tsLabelMediumMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 8);

TextStyle tsLabelMediumSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 8);

TextStyle tsLabelMediumBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 8);

TextStyle tsLabelSmallRegular(Color color) =>
    customTextStyle(color, FontWeight.w400, 6);

TextStyle tsLabelSmallMedium(Color color) =>
    customTextStyle(color, FontWeight.w500, 6);

TextStyle tsLabelSmallSemiBold(Color color) =>
    customTextStyle(color, FontWeight.w600, 6);

TextStyle tsLabelSmallBold(Color color) =>
    customTextStyle(color, FontWeight.w700, 6);
