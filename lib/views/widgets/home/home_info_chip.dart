import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/utils/app_extensions.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_dimensions.dart';
import '../../../utils/app_spacing.dart';

class HomeInfoChip extends StatelessWidget {
  final String label;
  final String value;
  final bool isDark;

  const HomeInfoChip({
    super.key,
    required this.label,
    required this.value,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.d14,
        vertical: AppDimensions.d10,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.d90.r),
        color: isDark
            ? AppColors.whiteWithAlpha(AppDimensions.opacity012)
            : AppColors.colorF0F9FF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label).regularText(
            isDark ? AppColors.white : AppColors.color6D6F71,
            AppDimensions.d12.sp,
          ),
          SizedBox(height: AppSpacing.xs),
          Text(value).plainSemiBoldText(
            isDark ? AppColors.white : AppColors.color6D6F71,
            AppDimensions.d14.sp,
          ),
        ],
      ),
    );
  }
}
