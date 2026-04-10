import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../helper/common_widgets.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/app_dimensions.dart';

/// Placeholder box used while images load and inside [HomeShimmerLoading].
class HomeShimmerBox extends StatelessWidget {
  final double width;
  final double height;
  final double radius;

  const HomeShimmerBox({
    super.key,
    required this.width,
    required this.height,
    required this.radius,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final base = isDark ? AppColors.color2A2A2C : AppColors.colorE8E8ED;
    final highlight = isDark ? AppColors.color3A3A3D : AppColors.colorF4F4F8;
    return Shimmer.fromColors(
      baseColor: base,
      highlightColor: highlight,
      child: CommonWidgets.shimmerTile(
        height,
        width: width,
        radius: radius,
        color: base,
      ),
    );
  }
}

class HomeShimmerCard extends StatelessWidget {
  final double height;

  const HomeShimmerCard({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return HomeShimmerBox(
      width: double.infinity,
      height: height,
      radius: AppDimensions.d24,
    );
  }
}
