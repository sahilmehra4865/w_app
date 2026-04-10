import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';

import '../locator.dart';
import '../models/quote_model.dart';
import '../models/weather_models.dart';
import 'fetch_data_exception.dart';

class ApiService {
  Dio dio = locator.get<Dio>();
    String weatherUrl =
      'https://api.openweathermap.org/data/2.5/weather';

  //used to get 5 days weather
    String forecastUrl =
      'https://api.openweathermap.org/data/2.5/forecast';

    String openWeatherApiKey = 'fdebaa0c4e23384786a9601b97d0328e';
    String quotableUrl = 'https://zenquotes.io/api/today';

  //this api is used fetch weather by city
  Future<WeatherData> fetchWeatherByCity(String city) async {
    try {
      commonHeader();
      final q = city.trim();
      if (q.isEmpty) {
        throw FetchDataException('City not found');
      }
      final currentRes = await dio.get(
        weatherUrl,
        queryParameters: {'q': q, 'appid': openWeatherApiKey, 'units': 'metric'},
      );
      final forecastRes = await dio.get(
        forecastUrl,
        queryParameters: {'q': q, 'appid': openWeatherApiKey, 'units': 'metric'},
      );
      return _mergeWeatherAndForecast(
        currentRes.data as Map<String, dynamic>,
        forecastRes.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw throwException(e);
    } catch (e) {
      if (e is FetchDataException) rethrow;
      throw throwException(DioException(requestOptions: RequestOptions(path: '')));
    }
  }

  Future<WeatherData> fetchWeatherByLocation({required double latitude, required double longitude}) async {
    try {
      commonHeader();
      final currentRes = await dio.get(
        weatherUrl,
        queryParameters: {
          'lat': latitude,
          'lon': longitude,
          'appid': openWeatherApiKey,
          'units': 'metric',
        },
      );
      final forecastRes = await dio.get(
        forecastUrl,
        queryParameters: {
          'lat': latitude,
          'lon': longitude,
          'appid': openWeatherApiKey,
          'units': 'metric',
        },
      );
      return _mergeWeatherAndForecast(
        currentRes.data as Map<String, dynamic>,
        forecastRes.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw throwException(e);
    } catch (_) {
      throw throwException(DioException(requestOptions: RequestOptions(path: '')));
    }
  }

  Future<Quote> fetchThoughtOfTheDay() async {
    try {
      final response = await dio.get(quotableUrl);

      final data = response.data as List;
      final quoteJson = data.first as Map<String, dynamic>;

      return Quote.fromQuotableJson(quoteJson);
    } on DioException catch (e) {
      throw throwException(e);
    } catch (e) {
      throw throwException(
        DioException(
          requestOptions: RequestOptions(path: ''),
          error: e,
        ),
      );
    }
  }

  /// current weather and 5 days for cast data
  WeatherData _mergeWeatherAndForecast(Map<String, dynamic> currentJson, Map<String, dynamic> forecastJson) {
    final main = currentJson['main'] as Map<String, dynamic>? ?? {};
    final weatherList = currentJson['weather'] as List<dynamic>? ?? [];
    final w0 = weatherList.isNotEmpty ? weatherList.first as Map<String, dynamic> : <String, dynamic>{};
    final wind = currentJson['wind'] as Map<String, dynamic>? ?? {};

    final cityName = currentJson['name'] as String? ?? '';

    final daily = _dailyFromForecastList(forecastJson);

    return WeatherData(
      cityName: cityName,
      currentTemp: (main['temp'] as num?)?.toDouble() ?? 0,
      condition: w0['main'] as String? ?? '',
      iconCode: w0['icon'] as String? ?? '',
      feelsLike: (main['feels_like'] as num?)?.toDouble() ?? 0,
      humidity: (main['humidity'] as num?)?.toInt() ?? 0,
      windSpeed: (wind['speed'] as num?)?.toDouble() ?? 0,
      daily: daily,
    );
  }

  /// forecast entries into up to 5 calendar days min max temp and icon
  List<DailyForecast> _dailyFromForecastList(Map<String, dynamic> forecastJson) {
    final List<dynamic> list = forecastJson['list'] ?? [];
    if (list.isEmpty) {
      return [];
    }

    final Map<DateTime, List<dynamic>> grouped = {};
    for (final item in list) {
      final map = item as Map<String, dynamic>;
      final dt = DateTime.fromMillisecondsSinceEpoch((map['dt'] as int) * 1000, isUtc: true).toLocal();
      final dateOnly = DateTime(dt.year, dt.month, dt.day);
      grouped.putIfAbsent(dateOnly, () => []).add(item);
    }

    final List<DailyForecast> days = [];
    final sortedKeys = grouped.keys.toList()..sort();
    for (final key in sortedKeys.take(5)) {
      final entries = grouped[key]!;
      double minTemp = double.infinity;
      double maxTemp = -double.infinity;
      String icon = '';

      for (final e in entries) {
        final em = e as Map<String, dynamic>;
        final m = em['main'] as Map<String, dynamic>? ?? {};
        final double tMin = (m['temp_min'] as num?)?.toDouble() ?? 0;
        final double tMax = (m['temp_max'] as num?)?.toDouble() ?? 0;
        if (tMin < minTemp) minTemp = tMin;
        if (tMax > maxTemp) maxTemp = tMax;
        final wl = em['weather'] as List<dynamic>? ?? [];
        if (wl.isNotEmpty) {
          icon = (wl.first as Map<String, dynamic>)['icon'] as String? ?? icon;
        }
      }

      days.add(
        DailyForecast(
          date: key,
          iconCode: icon,
          minTemp: minTemp.isFinite ? minTemp : 0,
          maxTemp: maxTemp.isFinite ? maxTemp : 0,
        ),
      );
    }
    return days;
  }

  /// handle excpetion from api
  static String? openWeatherErrorMessageFromResponse(Response<dynamic>? response) {
    final data = response?.data;
    if (data == null) return null;

    Map<String, dynamic>? map;
    if (data is Map<String, dynamic>) {
      map = data;
    } else if (data is Map) {
      map = Map<String, dynamic>.from(data);
    } else if (data is String) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map<String, dynamic>) {
          map = decoded;
        } else if (decoded is Map) {
          map = Map<String, dynamic>.from(decoded);
        }
      } catch (_) {}
    }
    if (map == null) return null;

    final message = map['message'];
    if (message != null && message.toString().trim().isNotEmpty) {
      return message.toString();
    }
    final cod = map['cod'];
    if (cod != null && cod.toString().trim().isNotEmpty) {
      return cod.toString();
    }
    return null;
  }

  Exception throwException(DioException e) {
    if (e.type == DioExceptionType.connectionError || e.type == DioExceptionType.connectionTimeout) {
      return const SocketException("internet_connection");
    }
    final apiMessage = openWeatherErrorMessageFromResponse(e.response);
    if (apiMessage != null && apiMessage.isNotEmpty) {
      return FetchDataException(apiMessage);
    }
    return FetchDataException(e.message);
  }

  void commonHeader() {
    dio.options.headers['Content-Type'] = 'application/json';
  }
}
