import 'dart:io';

import 'package:geolocator/geolocator.dart';
import 'package:weather/helper/dialog_helper.dart';

import '../helper/shared_prefs.dart';
import '../models/quote_model.dart';
import '../models/weather_models.dart';
import '../services/fetch_data_exception.dart';
import 'base_provider.dart';

class HomeProvider extends BaseProvider {
  WeatherData? weather;
  Quote? quote;
  String? errorMessage;
  bool isDarkTheme = false;

  Future<void> init() async {
    await _loadTheme();
    await loadInitialWeatherFromCurrentLocation();
  }

  Future<void> _loadTheme() async {
    isDarkTheme = SharedPrefs.prefs?.getBool(SharedPrefs.isDarkTheme) ?? false;
    customNotify();
  }

  Future<void> toggleTheme() async {
    isDarkTheme = !isDarkTheme;
    await SharedPrefs.prefs?.setBool(SharedPrefs.isDarkTheme, isDarkTheme);
    customNotify();
  }

  Future<void> loadInitialWeatherFromCurrentLocation() async {
    setState(ViewState.busy);
    try {
      final locationOk = await _ensureLocationPermission();
      if (!locationOk) {
        DialogHelper.message(errorMessage ?? 'Location unavailable', translateMessage: false);
        setState(ViewState.idle);
        return;
      }

      final Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.low),
      );
      await _fetchWeatherByLocation(position.latitude, position.longitude, showLoader: false);
      await fetchThoughtOfTheDay();
    } on SocketException {
      errorMessage = 'No internet connection';
    } catch (e) {
      errorMessage = 'Something went wrong';
    } finally {
      setState(ViewState.idle);
    }
  }

  Future<void> fetchWeatherByLocation(double lat, double lon) async {
    return _fetchWeatherByLocation(lat, lon, showLoader: true);
  }

  Future<void> _fetchWeatherByLocation(double lat, double lon, {required bool showLoader}) async {
    try {
      errorMessage = null;
      if (showLoader) {
        setState(ViewState.busy);
      }
      weather = await api.fetchWeatherByLocation(latitude: lat, longitude: lon);
    } on SocketException {
      errorMessage = 'No internet connection';
      DialogHelper.message(errorMessage!, translateMessage: false);
    } on FetchDataException catch (e) {
      final msg = e.message ?? e.toString();
      errorMessage = msg;
      DialogHelper.message(msg, translateMessage: false);
    } catch (e) {
      errorMessage = 'Failed to load weather';
      DialogHelper.message(errorMessage!, translateMessage: false);
    } finally {
      if (showLoader) {
        setState(ViewState.idle);
      }
    }
  }

  Future<void> fetchWeatherByCity(String city) async {
    if (city.trim().isEmpty) return;
    try {
      errorMessage = null;
      setState(ViewState.busy);
      weather = await api.fetchWeatherByCity(city);
      await fetchThoughtOfTheDay();
    } on SocketException {
      errorMessage = 'No internet connection';
      DialogHelper.message(errorMessage!, translateMessage: false);
    } on FetchDataException catch (e) {
      final msg = e.message ?? e.toString();
      errorMessage = msg;
      DialogHelper.message(msg, translateMessage: false);
    } catch (e) {
      errorMessage = 'Invalid city or API error';
      DialogHelper.message(errorMessage!, translateMessage: false);
    } finally {
      setState(ViewState.idle);
    }
  }

  Future<void> fetchThoughtOfTheDay() async {
    try {
      quote = await api.fetchThoughtOfTheDay();
      customNotify();
    } catch (_) {
      // Silent failure, we still show weather.
    }
  }

  Future<bool> _ensureLocationPermission() async {
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.deniedForever) {
      errorMessage = 'Location permission blocked. Enable it in app settings.';
      return false;
    }
    if (permission == LocationPermission.denied) {
      errorMessage = 'Location permission denied';
      return false;
    }

    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      errorMessage = 'Turn on Location (GPS) in device settings';
      return false;
    }

    errorMessage = null;
    return true;
  }
}
