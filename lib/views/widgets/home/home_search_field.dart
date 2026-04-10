import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../helper/decoration.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_dimensions.dart';

class HomeSearchField extends StatelessWidget {
  final void Function(String) onSubmitted;

  const HomeSearchField({super.key, required this.onSubmitted});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.d16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimensions.d16.r),

        boxShadow: [
          BoxShadow(
            color: AppColors.blackWithAlpha(
              isDark ? AppDimensions.opacity018 : AppDimensions.opacity006,
            ),
            blurRadius: AppDimensions.d16,
            offset: Offset(0, AppDimensions.d8),
          ),
        ],
      ),
      child: TextField(
        onTapOutside: (_) => FocusScope.of(context).unfocus(),
        decoration: InputDecoration(
          hintText: 'search_city'.tr(),
          prefixIcon: const Icon(Icons.search),
          filled: true,
          fillColor: isDark ? AppColors.color1C1C1E : AppColors.white,
          border: AppDecorations.outlineInputBorder,
          enabledBorder: AppDecorations.outlineInputBorder,
          focusedBorder: AppDecorations.outlineInputBorderFocused,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.d16,
            vertical: AppDimensions.d12,
          ),
        ),
        textInputAction: TextInputAction.search,
        onSubmitted: onSubmitted,
      ),
    );
  }
}
