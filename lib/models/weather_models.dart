class WeatherData {
  final String cityName;
  final double currentTemp;
  final String condition;
  final String iconCode;
  final double feelsLike;
  final int humidity;
  final double windSpeed;
  final List<DailyForecast> daily;

  WeatherData({
    required this.cityName,
    required this.currentTemp,
    required this.condition,
    required this.iconCode,
    required this.feelsLike,
    required this.humidity,
    required this.windSpeed,
    required this.daily,
  });
}

class DailyForecast {
  final DateTime date;
  final String iconCode;
  final double minTemp;
  final double maxTemp;

  DailyForecast({
    required this.date,
    required this.iconCode,
    required this.minTemp,
    required this.maxTemp,
  });
}

