# Weather App (Flutter Assignment)

Production-ready weather app built with Flutter using Provider + Dio.

## Features

- Current weather for detected location (using device GPS)
- Search weather by city name
- 5-day forecast (horizontal cards)
- Thought of the day (quote integration)
- Full loading, empty, and error states
- Light/Dark mode with persistence via `SharedPreferences`
- Pull-to-refresh on weather content
- Shimmer loading placeholders for polished UX

## APIs Integrated

- Weather: [OpenWeatherMap](https://openweathermap.org/api)
- Quote: [ZenQuotes](https://zenquotes.io/api/today)

## Architecture

- State management: `Provider` with a shared `BaseProvider`
- Networking: `Dio` with centralized `ApiService`
- Dependency injection: `GetIt`
- Routing: centralized route generator in `lib/Routes/router.dart`
- Models: dedicated model classes for weather + quote parsing

## Folder Structure

- `lib/Views/` UI screens and reusable view wrappers
- `lib/provider/` state and business logic
- `lib/services/` API service, navigation service, exception handling
- `lib/models/` data models and parsing
- `lib/helper/` common widgets, dialogs, local persistence helpers
- `lib/utils/` constants, spacing, colors, dimensions, routes, extensions

## Error Handling Coverage

- No internet connection
- API timeout/connection failure
- Invalid city lookup
- API-side errors and fallback messages
- Location permission denied / denied forever / GPS disabled

## Run Locally

```bash
flutter pub get
flutter run
```

## Known Limitations

- API key is currently in source for assignment convenience (should be moved to secure config for production)
- Quote API may intermittently fail; weather still loads normally
- Forecast is grouped from 3-hour OpenWeather entries into daily min/max summary
