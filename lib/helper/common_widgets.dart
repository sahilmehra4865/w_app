import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/utils/app_extensions.dart';

import '../services/navigation_service.dart';
import '../utils/app_colors.dart';
import '../utils/app_dimensions.dart';

class CommonWidgets {
  /// hide keyBoard ~~~~~~~~~~~~~~~~~~~~~~~~~
  static void hideKeyboard({BuildContext? widgetContext}) {
    BuildContext context =
        widgetContext ?? NavigationService.navigatorKey.currentContext!;
    FocusScope.of(context).requestFocus(FocusNode());

    FocusScopeNode currentFocus = FocusScope.of(context);
    if (!currentFocus.hasPrimaryFocus) {
      currentFocus.unfocus();
    }
  }

  /// common shimmer tile ~~~~~~~~~~~~~~~~~~~~~~~~~
  static Widget shimmerTile(
    double height, {
    double? width,
    double radius = 0.0,
    Color? color,
    EdgeInsets? margin,
  }) {
    return Container(
      height: height,
      width:
          width ??
          MediaQuery.of(
            NavigationService.navigatorKey.currentContext!,
          ).size.width,
      margin: margin,
      decoration: BoxDecoration(
        color: color ?? AppColors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}

class CommonButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isPrimary;

  const CommonButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isPrimary = true,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isPrimary ? AppColors.primaryColor : AppColors.white,
          foregroundColor: isPrimary ? AppColors.white : AppColors.color1B130F,
          padding: const EdgeInsets.symmetric(vertical: AppDimensions.d16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.d24),
          ),
        ),
        onPressed: onTap,
        child: Text(text).semiBoldText(AppColors.white, AppDimensions.d16.sp),
      ),
    );
  }
}
