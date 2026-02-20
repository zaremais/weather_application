import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:weather_application/features/weather/data/models/weather.dart';
import 'package:weather_application/features/weather/presentation/providers/weather_notifire.dart';

class WeatherScreen extends ConsumerWidget {
  WeatherScreen({super.key});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherState = ref.watch(weatherProvider);

    return weatherState.when(
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (err, stack) =>
          Scaffold(body: Center(child: Text('Ошибка: $err'))),
      data: (data) {
        return Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/${data.day?.type}.png'),
              fit: BoxFit.cover,
            ),
          ),
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    _buildSearchField(ref),
                    const SizedBox(height: 20),
                    _buildCurrentWeather(data.day),
                    const Divider(color: Colors.white30),
                    Expanded(child: _buildWeekForecast(data.week)),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildSearchField(WidgetRef ref) {
    return TextField(
      controller: controller,
      style: const TextStyle(color: Colors.white),
      textInputAction: TextInputAction.search,
      onSubmitted: (value) =>
          ref.read(weatherProvider.notifier).searchCity(value),
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        focusedBorder: InputBorder.none,
        hintText: 'Введите город',
        filled: true,
        fillColor: Colors.black26,
        suffixIcon: IconButton(
          icon: const Icon(Icons.search, color: Colors.white),
          onPressed: () =>
              ref.read(weatherProvider.notifier).searchCity(controller.text),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.blue),
        ),
      ),
    );
  }

  Widget _buildCurrentWeather(Weather? weather) {
    if (weather == null) return const SizedBox();
    return Column(
      children: [
        Image.network(
          'https://openweathermap.org/img/wn/${weather.icon}@4x.png',
          width: 120,
          height: 120,
        ),
        Text(
          '${weather.temp}°C',
          style: const TextStyle(fontSize: 64, color: Colors.white),
        ),
        Text(
          '${weather.maxTemp}°C / ${weather.minTemp}°C',
          style: const TextStyle(fontSize: 20, color: Colors.white70),
        ),
      ],
    );
  }

  Widget _buildWeekForecast(List<Weather>? week) {
    return ListView.builder(
      itemCount: week?.length ?? 0,
      itemBuilder: (context, i) {
        final item = week![i];
        return ListTile(
          leading: Image.network(
            'https://openweathermap.org/img/wn/${item.icon}.png',
          ),
          title: Text(
            '${item.temp}°C',
            style: const TextStyle(color: Colors.white),
          ),
          subtitle: Text(
            '${item.maxTemp}°/${item.minTemp}°',
            style: const TextStyle(color: Colors.white70),
          ),
          trailing: Text(
            item.weekday,
            style: const TextStyle(color: Colors.white),
          ),
        );
      },
    );
  }
}
