import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/utils/app_extensions.dart';

import '../provider/base_provider.dart';
import '../provider/home_provider.dart';
import '../utils/app_colors.dart';
import '../utils/app_dimensions.dart';
import '../utils/app_spacing.dart';
import 'base_view.dart';
import 'widgets/home/home.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<HomeProvider>(
      onModelReady: (model) => model.init(),
      builder: (context, provider, child) {
        final isLoading = provider.state == ViewState.busy && provider.weather == null;
        final showTopLoader = provider.state == ViewState.busy && provider.weather != null;
        return Scaffold(
          backgroundColor: provider.isDarkTheme ? AppColors.color101012 : AppColors.colorF5F4F9,
          appBar: appBar(provider),
          body: SafeArea(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: provider.isDarkTheme
                      ? const [AppColors.color151518, AppColors.color101012]
                      : const [AppColors.colorFFF8F2, AppColors.colorF5F4F9],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showTopLoader) LinearProgressIndicator(minHeight: AppDimensions.d2),
                  SizedBox(height: AppSpacing.xs),
                  HomeSearchField(onSubmitted: provider.fetchWeatherByCity),
                  SizedBox(height: AppSpacing.sm),
                  if (provider.errorMessage != null && provider.weather == null)
                    HomeErrorState(
                      message: provider.errorMessage!,
                      onRetry: provider.init,
                      isDark: provider.isDarkTheme,
                    )
                  else if (isLoading)
                    const Expanded(child: HomeShimmerLoading())
                  else if (provider.weather == null)
                    HomeEmptyState(isDark: provider.isDarkTheme)
                  else
                    Expanded(
                      child: RefreshIndicator(
                        onRefresh: () => provider.fetchWeatherByCity(provider.weather!.cityName),
                        child: SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              HomeCurrentWeatherCard(isDark: provider.isDarkTheme, provider: provider),
                              SizedBox(height: AppSpacing.md),
                              HomeForecastSection(isDark: provider.isDarkTheme, provider: provider),
                              SizedBox(height: AppSpacing.md),
                              HomeThoughtOfDayCard(isDark: provider.isDarkTheme, provider: provider),
                              SizedBox(height: AppSpacing.md),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  AppBar appBar(HomeProvider provider) {
    return AppBar(
      centerTitle: false,
      title: provider.weather?.cityName.isNotEmpty == true
          ? Text(
              provider.weather!.cityName,
            ).plainSemiBoldText(provider.isDarkTheme ? AppColors.white : AppColors.color1B130F, AppDimensions.d20.sp)
          : Text(
              'weather',
            ).semiBoldText(provider.isDarkTheme ? AppColors.white : AppColors.color1B130F, AppDimensions.d20.sp),
      actions: [
        IconButton(
          icon: Icon(
            provider.isDarkTheme ? Icons.dark_mode : Icons.sunny,
            color: provider.isDarkTheme ? AppColors.white : AppColors.colorFFFD37,
          ),
          onPressed: provider.toggleTheme,
        ),
      ],
    );
  }
}
