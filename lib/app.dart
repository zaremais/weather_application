import 'package:flutter/material.dart';
import 'package:weather_application/core/theme/theme.dart';
import 'package:weather_application/features/weather/presentation/screens/weather_screen.dart';

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(theme: theme, home: WeatherScreen());
  }
}
