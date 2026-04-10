import 'package:flutter/material.dart';

import '../../../utils/app_dimensions.dart';
import '../../../utils/app_spacing.dart';
import 'home_shimmer_widgets.dart';

class HomeShimmerLoading extends StatelessWidget {
  const HomeShimmerLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.d16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const HomeShimmerCard(height: AppDimensions.d190),
          const SizedBox(height: AppSpacing.md),
          const HomeShimmerBox(
            width: AppDimensions.d150,
            height: AppDimensions.d16,
            radius: AppDimensions.d8,
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              const Expanded(
                child: HomeShimmerCard(height: AppDimensions.d110),
              ),
              SizedBox(width: AppSpacing.sm),
              const Expanded(
                child: HomeShimmerCard(height: AppDimensions.d110),
              ),
              SizedBox(width: AppSpacing.sm),
              const Expanded(
                child: HomeShimmerCard(height: AppDimensions.d110),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          const HomeShimmerCard(height: AppDimensions.d130),
        ],
      ),
    );
  }
}
