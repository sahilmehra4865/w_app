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
import 'home_info_chip.dart';
import 'home_shimmer_widgets.dart';

class HomeCurrentWeatherCard extends StatelessWidget {
  final bool isDark;
  final HomeProvider provider;

  const HomeCurrentWeatherCard({
    super.key,
    required this.isDark,
    required this.provider,
  });

  @override
  Widget build(BuildContext context) {
    final weather = provider.weather!;
    return Padding(
      padding:  EdgeInsets.symmetric(horizontal: AppDimensions.d16.w),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppDimensions.d16),
        decoration: AppDecorations.cardDecoration(isDark: isDark).copyWith(
          gradient: LinearGradient(
            colors: isDark
                ? const [AppColors.color27272A, AppColors.color1C1C1E]
                : const [AppColors.white, AppColors.colorFFF2E8],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('today').mediumText(
              isDark ? AppColors.white : AppColors.color1B130F,
              AppDimensions.d16.sp,
            ),
            SizedBox(height: AppSpacing.xs),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${weather.currentTemp.toStringAsFixed(0)}°',
                      ).plainBoldText(
                        isDark ? AppColors.white : AppColors.color1B130F,
                        AppDimensions.d40.sp,
                      ),
                      SizedBox(height: AppSpacing.xs),
                      Text(weather.condition).plainMediumText(
                        isDark ? AppColors.white : AppColors.color6D6F71,
                        AppDimensions.d16.sp,
                      ),
                    ],
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CachedNetworkImage(
                      width: AppDimensions.iconLarge,
                      height: AppDimensions.iconLarge,
                      progressIndicatorBuilder: (_, url, progress) =>
                          const HomeShimmerBox(
                            width: AppDimensions.iconLarge,
                            height: AppDimensions.iconLarge,
                            radius: AppDimensions.d12,
                          ),
                      errorWidget: (_, _, _) =>
                          const Icon(Icons.cloud, size: AppDimensions.iconLarge),
                      imageUrl:
                          'https://openweathermap.org/img/wn/${weather.iconCode}@2x.png',
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: AppSpacing.sm),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                HomeInfoChip(
                  label: 'feels_like',
                  value: '${weather.feelsLike.toStringAsFixed(0)}°',
                  isDark: isDark,
                ),
                HomeInfoChip(
                  label: 'humidity',
                  value: '${weather.humidity}%',
                  isDark: isDark,
                ),
                HomeInfoChip(
                  label: 'wind',
                  value: 'wind_speed_format'.tr(
                    namedArgs: {'speed': weather.windSpeed.toStringAsFixed(1)},
                  ),
                  isDark: isDark,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
