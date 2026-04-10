import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../helper/decoration.dart';
import 'app_dimensions.dart';

extension ExtendText on Text {
  Widget regularText(
    Color color,
    double textSize, {
    TextAlign? align,
    int? maxLines,
    TextOverflow? overflow,
    TextDecoration? textDecoration,
    double? height,
    double? letterSpacing,
  }) {
    return Text(
      data!.tr(),
      maxLines: maxLines,
      overflow: overflow,
      textAlign: align,
      style: ViewDecoration.textStyle(
        textSize,
        color,
        FontWeight.w400,
        decoration: textDecoration ?? TextDecoration.none,
        decorationColor: color,
        height: height ?? AppDimensions.d1,
        letterSpacing: letterSpacing,
      ),
    );
  }

  Widget mediumText(
    Color color,
    double textSize, {
    TextAlign? align,
    int? maxLines,
    TextOverflow? overflow,
    double? height,
    double? letterSpacing,
  }) {
    return Text(
      data!.tr(),
      maxLines: maxLines,
      overflow: overflow,
      textAlign: align,
      style: ViewDecoration.textStyle(
        textSize,
        color,
        FontWeight.w500,
        height: height ?? AppDimensions.d1,
        letterSpacing: letterSpacing,
      ),
    );
  }

  Widget semiBoldText(
    Color color,
    double textSize, {
    TextAlign? align,
    int? maxLines,
    TextOverflow? overflow,
    double? height,
    double? letterSpacing,
  }) {
    return Text(
      data!.tr(),
      maxLines: maxLines,
      overflow: overflow,
      textAlign: align,
      style: ViewDecoration.textStyle(
        textSize,
        color,
        FontWeight.w600,
        height: height ?? AppDimensions.d1,
        letterSpacing: letterSpacing,
      ),
    );
  }

  Widget boldText(
    Color color,
    double textSize, {
    TextAlign? align,
    int? maxLines,
    TextOverflow? overflow,
    FontWeight? fontWeight,
    double? letterSpacing,
  }) {
    return Text(
      data!.tr(),
      maxLines: maxLines,
      overflow: overflow,
      textAlign: align,
      style: ViewDecoration.textStyle(
        textSize,
        color,
        fontWeight ?? FontWeight.w700,
        letterSpacing: letterSpacing,
      ),
    );
  }
}

/// For API/dynamic text that must **not** go through `.tr()` as a key.
extension ExtendPlainText on Text {
  Widget plainRegularText(
    Color color,
    double textSize, {
    TextAlign? align,
    int? maxLines,
    TextOverflow? overflow,
    double? height,
    double? letterSpacing,
  }) {
    return Text(
      data ?? '',
      maxLines: maxLines,
      overflow: overflow,
      textAlign: align,
      style: ViewDecoration.textStyle(
        textSize,
        color,
        FontWeight.w400,
        height: height ?? AppDimensions.d1,
        letterSpacing: letterSpacing,
      ),
    );
  }

  Widget plainMediumText(
    Color color,
    double textSize, {
    TextAlign? align,
    int? maxLines,
    TextOverflow? overflow,
    double? height,
    double? letterSpacing,
  }) {
    return Text(
      data ?? '',
      maxLines: maxLines,
      overflow: overflow,
      textAlign: align,
      style: ViewDecoration.textStyle(
        textSize,
        color,
        FontWeight.w500,
        height: height ?? AppDimensions.d1,
        letterSpacing: letterSpacing,
      ),
    );
  }

  Widget plainSemiBoldText(
    Color color,
    double textSize, {
    TextAlign? align,
    int? maxLines,
    TextOverflow? overflow,
    double? height,
    double? letterSpacing,
  }) {
    return Text(
      data ?? '',
      maxLines: maxLines,
      overflow: overflow,
      textAlign: align,
      style: ViewDecoration.textStyle(
        textSize,
        color,
        FontWeight.w600,
        height: height ?? AppDimensions.d1,
        letterSpacing: letterSpacing,
      ),
    );
  }

  Widget plainBoldText(
    Color color,
    double textSize, {
    TextAlign? align,
    int? maxLines,
    TextOverflow? overflow,
    double? height,
    double? letterSpacing,
  }) {
    return Text(
      data ?? '',
      maxLines: maxLines,
      overflow: overflow,
      textAlign: align,
      style: ViewDecoration.textStyle(
        textSize,
        color,
        FontWeight.w700,
        height: height ?? AppDimensions.d1,
        letterSpacing: letterSpacing,
      ),
    );
  }
}
