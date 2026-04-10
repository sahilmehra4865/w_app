import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helper/shared_prefs.dart';
import 'services/navigation_service.dart';
import 'utils/app_colors.dart';
import 'utils/app_routes.dart';
import 'Routes/router.dart';
import 'locator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  SharedPrefs.prefs = await SharedPreferences.getInstance();
  setUpLocator();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(
    EasyLocalization(supportedLocales: [Locale('en')], path: 'lang', fallbackLocale: Locale('en'), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  ThemeData _lightTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primaryColor,
      scaffoldBackgroundColor: AppColors.colorF5F4F9,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor, brightness: Brightness.light),
      appBarTheme: const AppBarTheme(elevation: 0, backgroundColor: Colors.transparent),
      fontFamily: 'DMSans',
    );
  }

  ThemeData _darkTheme() {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.primaryColor,
      scaffoldBackgroundColor: AppColors.color101012,
      colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryColor, brightness: Brightness.dark),
      appBarTheme: const AppBarTheme(elevation: 0, backgroundColor: Colors.transparent),
      fontFamily: 'DMSans',
    );
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (_, child) {
        return MaterialApp(
          title: 'app_title'.tr(),
          debugShowCheckedModeBanner: false,
          navigatorKey: NavigationService.navigatorKey,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
          theme: _lightTheme(),
          darkTheme: _darkTheme(),
          onGenerateRoute: Routes.generateRoute,
          initialRoute: AppRoutes.splashPage,
          builder: (BuildContext context, Widget? child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(textScaler: const TextScaler.linear(1.0)),
              child: child!,
            );
          },
        );
      },
    );
  }
}
