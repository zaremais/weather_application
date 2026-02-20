import 'package:env_flutter/env_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_application/app.dart';

void main() async {
  await dotenv.load();

  runApp(ProviderScope(child: const WeatherApp()));
}
