import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:weather/services/navigation_service.dart';
import 'package:weather/utils/app_extensions.dart';
import 'package:weather/utils/app_spacing.dart';

import '../utils/app_colors.dart';
import '../utils/app_dimensions.dart';
import '../utils/app_routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    _goToHome();
  }

  Future<void> _goToHome() async {
    await Future<void>.delayed(Duration(seconds: AppDimensions.splashDelaySeconds));
    if (!mounted) return;
    NavigationService.navigateAndRemoveUntil(AppRoutes.homePage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.colorFDF4EC, AppColors.colorF9E4D3, AppColors.primaryColor],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              duration: Duration(milliseconds: AppDimensions.splashScaleAnimationMs),
              scale: 1,
              curve: Curves.easeOutBack,
              child: Container(
                padding: const EdgeInsets.all(AppDimensions.d12),
                decoration: BoxDecoration(
                  color: AppColors.whiteWithAlpha(AppDimensions.opacity095),
                  borderRadius: BorderRadius.circular(AppDimensions.d24.r),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.blackWithAlpha(AppDimensions.opacity008),
                      blurRadius: AppDimensions.d24,
                      offset: Offset(0, AppDimensions.d10),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimensions.d16.r),
                  child: Image.asset(
                    'assets/splash_logo.jpg',
                    width: AppDimensions.d300.w,
                    height: AppDimensions.d200.w,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(height: AppSpacing.md),
            Text(
              'app_title',
            ).boldText(AppColors.color2A1E17, AppDimensions.d24.sp, letterSpacing: AppDimensions.letterSpacingTight),
            SizedBox(height: AppSpacing.xs),
            Text(
              'splash_subtitle',
            ).regularText(AppColors.blackWithAlpha(AppDimensions.opacity065), AppDimensions.d14.sp),
            SizedBox(height: AppSpacing.lg),
            SizedBox(
              width: AppDimensions.d32.w,
              height: AppDimensions.d32.w,
              child: CircularProgressIndicator(
                strokeWidth: AppDimensions.splashProgressStrokeWidth,
                color: AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
