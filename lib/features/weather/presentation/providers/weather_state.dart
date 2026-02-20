import 'package:weather_application/features/weather/data/models/weather.dart';

class WeatherState {
  final Weather? day;
  final List<Weather>? week;

  WeatherState({this.day, this.week});
}
