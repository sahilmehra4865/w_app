import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:weather/utils/app_extensions.dart';

import '../../../helper/decoration.dart';
import '../../../provider/home_provider.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_dimensions.dart';
import '../../../utils/app_spacing.dart';
import 'home_shimmer_widgets.dart';

class HomeForecastSection extends StatelessWidget {
  final bool isDark;
  final HomeProvider provider;

  const HomeForecastSection({super.key, required this.isDark, required this.provider});

  @override
  Widget build(BuildContext context) {
    final forecasts = provider.weather!.daily;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppDimensions.d16.w),
          child: Text(
            'days_forCast',
          ).semiBoldText(isDark ? AppColors.white : AppColors.color1B130F, AppDimensions.d16.sp),
        ),

        SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: AppDimensions.d120.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: forecasts.length,
            separatorBuilder: (_, _) => SizedBox(width: 0),
            itemBuilder: (context, index) {
              final item = forecasts[index];
              final dateLabel = DateFormat('EEE').format(item.date);
              return Padding(
                padding: EdgeInsets.only(left: AppSpacing.sm),
                child: Container(
                  padding: const EdgeInsets.all(AppDimensions.d16),
                  width: AppDimensions.d120.w,
                  decoration: AppDecorations.cardDecoration(isDark: isDark),
                  child: Column(
                    children: [
                      Text(
                        dateLabel,
                      ).mediumText(isDark ? AppColors.white : AppColors.color1B130F, AppDimensions.d14.sp),
                      CachedNetworkImage(
                        imageUrl: 'https://openweathermap.org/img/wn/${item.iconCode}@2x.png',
                        width: AppDimensions.iconMedium,
                        height: AppDimensions.iconMedium,
                        progressIndicatorBuilder: (_, url, progress) => const HomeShimmerBox(
                          width: AppDimensions.iconMedium,
                          height: AppDimensions.iconMedium,
                          radius: AppDimensions.d10,
                        ),
                        errorWidget: (_, _, _) => const Icon(Icons.cloud, size: AppDimensions.iconMedium),
                      ),
                      Text(
                        '${item.maxTemp.toStringAsFixed(0)}° / ${item.minTemp.toStringAsFixed(0)}°',
                      ).plainRegularText(isDark ? AppColors.white : AppColors.color6D6F71, AppDimensions.d12),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
