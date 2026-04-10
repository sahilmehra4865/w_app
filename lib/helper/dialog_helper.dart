import 'package:another_flushbar/flushbar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'decoration.dart';
import '../services/navigation_service.dart';
import '../utils/app_colors.dart';
import '../utils/app_dimensions.dart';
import '../utils/app_extensions.dart';

class DialogHelper {
  static Flushbar? myFlushBar;
  static void message(
    String message, {
    Color? color,
    Color? bgColor,
    bool? isNotError,
    int? seconds,

    /// When false, shows [message] exactly (e.g. API `message` field). When true, runs through `.tr()`.
    bool translateMessage = true,
  }) {
    dismissFlushBar();

    final textColor = color ?? AppColors.white;
    final fontSize = AppDimensions.d12.sp;

    final Widget textChild = translateMessage
        ? Text(message.tr()).regularText(
            textColor,
            fontSize,
            align: TextAlign.start,
          )
        : Text(
            message,
            textAlign: TextAlign.start,
            style: ViewDecoration.textStyle(
              fontSize,
              textColor,
              FontWeight.w400,
            ),
          );

    myFlushBar = Flushbar(
      messageText: SizedBox(
        width: double.infinity,
        child: Row(
          children: [
            Icon(
              (isNotError ?? false)
                  ? Icons.check_circle_outline
                  : Icons.error_outline,
              color: textColor,
            ),
            SizedBox(width: AppDimensions.d10.w),
            Expanded(child: textChild),
          ],
        ),
      ),
      dismissDirection: FlushbarDismissDirection.VERTICAL,
      flushbarPosition: FlushbarPosition.TOP,
      flushbarStyle: FlushbarStyle.FLOATING,
      margin: EdgeInsets.fromLTRB(
        AppDimensions.d20.w,
        20.0,
        AppDimensions.d28.w,
        0.0,
      ),
      padding: EdgeInsets.fromLTRB(
        AppDimensions.d14.w,
        AppDimensions.d8.h,
        AppDimensions.d12.w,
        AppDimensions.d8.h,
      ),
      borderRadius: BorderRadius.circular(AppDimensions.d10.r),
      backgroundColor: (isNotError ?? false)
          ? AppColors.primaryColor
          : AppColors.colorEB001B,
      duration: Duration(seconds: seconds ?? 3),
    );
    myFlushBar!.show(NavigationService.navigatorKey.currentContext!);
  }

  static void dismissFlushBar() {
    if (myFlushBar != null) {
      myFlushBar!.dismiss();
    }
  }
}
