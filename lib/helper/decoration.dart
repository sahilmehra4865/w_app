import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../services/navigation_service.dart';
import '../utils/app_colors.dart';
import '../utils/app_dimensions.dart';

class ViewDecoration {
  static TextStyle textStyle(
    double size,
    Color color,
    FontWeight fontWeight, {
    TextDecoration decoration = TextDecoration.none,
    double height = 1.0,
    String? fontFamily,
    Color? decorationColor,
    double? letterSpacing,
  }) {
    final shortestSide = MediaQuery.of(
      NavigationService.navigatorKey.currentContext!,
    ).size.shortestSide;
    final isTablet = shortestSide >= 600;
    return TextStyle(
      fontWeight: fontWeight,
      fontSize: isTablet ? size : (size).sp,
      color: color,
      decoration: decoration,
      decorationColor: decorationColor,
      fontFamily: 'DMSans',
      height: height,
      letterSpacing: letterSpacing,
    );
  }
}

class AppDecorations {
  static OutlineInputBorder get outlineInputBorder => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.d16),
    borderSide: const BorderSide(color: AppColors.colorE6E6E6, width: 1),
  );

  static OutlineInputBorder get outlineInputBorderFocused => OutlineInputBorder(
    borderRadius: BorderRadius.circular(AppDimensions.d16),
    borderSide: const BorderSide(color: AppColors.primaryColor, width: 1.2),
  );

  static BoxDecoration cardDecoration({required bool isDark}) {
    return BoxDecoration(
      color: isDark ? AppColors.color1C1C1E : AppColors.white,
      borderRadius: BorderRadius.circular(AppDimensions.d24),
      boxShadow: [
        BoxShadow(
          color: AppColors.blackWithAlpha(AppDimensions.opacity004),
          blurRadius: AppDimensions.d16,
          offset: Offset(0, AppDimensions.d8),
        ),
      ],
    );
  }
}
