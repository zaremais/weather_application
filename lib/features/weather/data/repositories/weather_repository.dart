import 'package:dio/dio.dart';
import 'package:env_flutter/env_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_application/features/weather/data/models/weather.dart';

final weatherRepositoryProvider = Provider<WeatherRepository>((ref) {
  return WeatherRepository();
});

class WeatherRepository {
  final Dio dio = Dio();
  final API_KEY = dotenv.env['API_KEY'];
  final weekdays = {
    1: "Понедельник",
    2: "Вторник",
    3: "Среда",
    4: "Четверг",
    5: "Пятница",
    6: "Суббота",
    7: "Воскресенье",
  };

  Future<Weather> getWeatherData(String city) async {
    final API_KEY = dotenv.env['API_KEY'];
    final response = await dio.get(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$API_KEY',
    );
    final data = response.data as Map<String, dynamic>;
    final weekdayNumber = DateTime.fromMillisecondsSinceEpoch(
      data['dt'] * 1000,
    ).weekday;
    final weekday = weekdays[weekdayNumber];

    final weather = Weather(
      temp: data['main']['temp'].toInt() - 273,
      maxTemp: data['main']['temp_max'].toInt() - 273,
      minTemp: data['main']['temp_min'].toInt() - 273,
      icon: data['weather'][0]['icon'],
      weekday: weekday as String,
      type: data['weather'][0]['main'],
    );

    return weather;
  }

  Future<List<Weather>> getWeatherForWeek(String city) async {
    final response = await dio.get(
      'https://api.openweathermap.org/data/2.5/forecast?q=${city}&appid=$API_KEY',
    );
    final data = response.data as Map<String, dynamic>;
    final days = data['list'];
    final List<Weather> res = [];
    String lastWeekday = '';
    for (var value in days) {
      final weekdayNumber = DateTime.fromMillisecondsSinceEpoch(
        value['dt'] * 1000,
      ).weekday;
      final weekday = weekdays[weekdayNumber];
      if (weekday == lastWeekday) {
        continue;
      }
      final weather = Weather(
        temp: value['main']['temp'].toInt() - 273,
        maxTemp: value['main']['temp_max'].toInt() - 273,
        minTemp: value['main']['temp_min'].toInt() - 273,
        icon: value['weather'][0]['icon'],
        weekday: weekday as String,
        type: value['weather'][0]['main'],
      );
      res.add(weather);
      lastWeekday = weekday;
    }

    return res;
  }
}
