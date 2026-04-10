import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';

import 'provider/home_provider.dart';
import 'services/api_services.dart';

GetIt locator = GetIt.instance;

void setUpLocator() {
  locator.registerLazySingleton(() => ApiService());
  locator.registerFactory<HomeProvider>(() => HomeProvider());

  //
  locator.registerLazySingleton<Dio>(() {
    Dio dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 12),
        receiveTimeout: const Duration(seconds: 12),
        sendTimeout: const Duration(seconds: 12),
      ),
    );
    dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        request: true,
        requestHeader: false,
        responseHeader: true,
      ),
    );
    return dio;
  });
}
