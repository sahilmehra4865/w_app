import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/utils/app_extensions.dart';

import '../../../utils/app_colors.dart';
import '../../../utils/app_dimensions.dart';
import '../../../utils/app_spacing.dart';

class HomeEmptyState extends StatelessWidget {
  final bool isDark;

  const HomeEmptyState({super.key, required this.isDark});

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
                Icons.cloud_queue,
                size: AppDimensions.d64,
                color: isDark
                    ? AppColors.whiteWithAlpha(AppDimensions.opacity24)
                    : AppColors.colorE6E6E6,
              ),
              SizedBox(height: AppSpacing.sm),
              Text('search_for_city', textAlign: TextAlign.center).regularText(
                isDark
                    ? AppColors.whiteWithAlpha(AppDimensions.opacity70)
                    : AppColors.color6D6F71,
                AppDimensions.d12,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
