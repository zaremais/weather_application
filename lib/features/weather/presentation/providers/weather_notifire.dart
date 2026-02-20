import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_application/features/weather/data/models/weather.dart';
import 'package:weather_application/features/weather/data/repositories/weather_repository.dart';
import 'package:weather_application/features/weather/presentation/providers/weather_state.dart';

final weatherProvider = AsyncNotifierProvider<WeatherNotifier, WeatherState>(
  WeatherNotifier.new,
);

class WeatherNotifier extends AsyncNotifier<WeatherState> {
  @override
  Future<WeatherState> build() async {
    return _fetchData('Москва');
  }

  Future<void> searchCity(String city) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _fetchData(city));
  }

  Future<WeatherState> _fetchData(String city) async {
    final repo = ref.read(weatherRepositoryProvider);

    final results = await Future.wait([
      repo.getWeatherData(city),
      repo.getWeatherForWeek(city),
    ]);

    return WeatherState(
      day: results[0] as Weather,
      week: results[1] as List<Weather>,
    );
  }
}
