import 'dart:ui';

class AppColors {
  AppColors._();

  static const Color white = Color(0xffffffff);
  static const Color black = Color(0xff000000);
  static const Color primaryColor = Color(0xffE0B08D);
  static const Color colorEB001B = Color(0xffEB001B);
  static const Color colorF5F4F9 = Color(0xffF5F4F9);
  static const Color color6D6F71 = Color(0xff6D6F71);
  static const Color colorE6E6E6 = Color(0xffE6E6E6);
  static const Color color1B130F = Color(0xff1B130F);
  static const Color colorFFFD37 = Color(0xffffbe00);
  static const Color colorF0F9FF = Color(0xffF0F9FF);

  /// Surfaces & gradients
  static const Color color101012 = Color(0xFF101012);
  static const Color color151518 = Color(0xFF151518);
  static const Color color1C1C1E = Color(0xFF1C1C1E);
  static const Color color27272A = Color(0xFF27272A);
  static const Color color2A1E17 = Color(0xFF2A1E17);
  static const Color color2A2A2C = Color(0xFF2A2A2C);
  static const Color color3A3A3D = Color(0xFF3A3A3D);
  static const Color colorE8E8ED = Color(0xFFE8E8ED);
  static const Color colorF4F4F8 = Color(0xFFF4F4F8);
  static const Color colorF4ECE6 = Color(0xFFF4ECE6);
  static const Color colorFDF4EC = Color(0xFFFDF4EC);
  static const Color colorF9E4D3 = Color(0xFFF9E4D3);
  static const Color colorFFF8F2 = Color(0xFFFFF8F2);
  static const Color colorFFF2E8 = Color(0xFFFFF2E8);

  /// White / black overlays (use with [AppDimensions] opacity constants)
  static Color whiteWithAlpha(double a) => white.withValues(alpha: a);
  static Color blackWithAlpha(double a) => black.withValues(alpha: a);
}
