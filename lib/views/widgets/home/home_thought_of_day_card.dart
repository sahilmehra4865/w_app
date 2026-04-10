import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/utils/app_extensions.dart';

import '../../../helper/decoration.dart';
import '../../../provider/home_provider.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_dimensions.dart';
import '../../../utils/app_spacing.dart';

class HomeThoughtOfDayCard extends StatelessWidget {
  final bool isDark;
  final HomeProvider provider;

  const HomeThoughtOfDayCard({
    super.key,
    required this.isDark,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final quote = provider.quote;
    if (quote == null) {
      return Padding(
        padding:  EdgeInsets.symmetric(horizontal: AppDimensions.d16.w),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(AppDimensions.d16),
          decoration: AppDecorations.cardDecoration(isDark: isDark),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppDimensions.d8),
                decoration: BoxDecoration(
                  color: isDark
                      ? AppColors.whiteWithAlpha(AppDimensions.opacity10)
                      : AppColors.colorF4ECE6,
                  borderRadius: BorderRadius.circular(AppDimensions.d12.r),
                ),
                child: const Icon(
                  Icons.format_quote,
                  color: AppColors.color6D6F71,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text('loading_thought').regularText(
                  isDark ? AppColors.white : AppColors.color6D6F71,
                  AppDimensions.d14.sp,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: AppDimensions.d16.w),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppDimensions.d16),
        decoration: AppDecorations.cardDecoration(isDark: isDark),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(AppDimensions.d8),
                  decoration: BoxDecoration(
                    color: isDark
                        ? AppColors.whiteWithAlpha(AppDimensions.opacity10)
                        : AppColors.colorF4ECE6,
                    borderRadius: BorderRadius.circular(AppDimensions.d12.r),
                  ),
                  child: Icon(
                    Icons.format_quote,
                    color: isDark ? AppColors.white : AppColors.color1B130F,
                  ),
                ),
                SizedBox(width: AppSpacing.xs),
                Text('thought_of_the_day').semiBoldText(
                  isDark ? AppColors.white : AppColors.color1B130F,
                  AppDimensions.d16.sp,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.xs),
            Text('"${quote.text}"').plainRegularText(
              isDark ? AppColors.white : AppColors.color6D6F71,
              AppDimensions.d14.sp,
              height: AppDimensions.d1pt4,
            ),
            SizedBox(height: AppSpacing.xs),
            Align(
              alignment: Alignment.centerRight,
              child:
                  Text(
                    'quote_author_line'.tr(namedArgs: {'author': quote.author}),
                  ).plainRegularText(
                    isDark ? AppColors.white : AppColors.color6D6F71,
                    AppDimensions.d12.sp,
                    height: AppDimensions.d1pt4,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
