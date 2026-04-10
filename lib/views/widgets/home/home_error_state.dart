import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/utils/app_extensions.dart';

import '../../../helper/common_widgets.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_dimensions.dart';
import '../../../utils/app_spacing.dart';

class HomeErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  final bool isDark;

  const HomeErrorState({
    super.key,
    required this.message,
    required this.onRetry,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: AppDimensions.d16.w),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.error_outline,
                size: AppDimensions.d64.sp,
                color: AppColors.colorEB001B,
              ),
              SizedBox(height: AppSpacing.xs),
              Text(message, textAlign: TextAlign.center).plainRegularText(
                isDark ? AppColors.white : AppColors.color6D6F71,
                AppDimensions.d14.sp,
                align: TextAlign.center,
              ),
              SizedBox(height: AppSpacing.sm),
              CommonButton(text: 'retry'.tr(), onTap: onRetry),
            ],
          ),
        ),
      ),
    );
  }
}
