import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class WeatherData {
  final String temp;
  final String condition;

  WeatherData({required this.temp, required this.condition});
}

class WeatherService {
  WeatherData? _cachedData;
  String? _cachedCity;
  DateTime? _lastFetchTime;
  static const Duration _cacheTtl = Duration(minutes: 30);

  Future<WeatherData> fetchWeather(String city, {bool forceRefresh = false}) async {
    if (!forceRefresh &&
        _cachedData != null &&
        _cachedCity == city &&
        _lastFetchTime != null &&
        DateTime.now().difference(_lastFetchTime!) < _cacheTtl) {
      return _cachedData!;
    }

    try {
      final uri = Uri.parse('https://wttr.in/${Uri.encodeComponent(city)}?format=j1');
      final response = await http.get(uri).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        final current = data['current_condition']?[0];
        if (current != null) {
          final tempC = current['temp_C'];
          final descList = current['weatherDesc'] as List?;
          final desc = descList != null && descList.isNotEmpty ? descList[0]['value'] : 'Sunny';
          
          _cachedData = WeatherData(
            temp: '${tempC ?? 22}°C',
            condition: desc ?? 'Sunny',
          );
          _cachedCity = city;
          _lastFetchTime = DateTime.now();
          return _cachedData!;
        }
      }
    } catch (_) {}

    return _cachedData ?? WeatherData(temp: '22°C', condition: 'Sunny');
  }

  static IconData getWeatherIcon(String condition) {
    final cond = condition.toLowerCase();
    if (cond.contains('rain') || cond.contains('drizzle')) {
      return CupertinoIcons.cloud_rain_fill;
    } else if (cond.contains('snow') || cond.contains('ice')) {
      return CupertinoIcons.cloud_snow_fill;
    } else if (cond.contains('cloud') || cond.contains('overcast')) {
      return CupertinoIcons.cloud_fill;
    } else if (cond.contains('thunder') || cond.contains('storm')) {
      return CupertinoIcons.cloud_bolt_fill;
    } else if (cond.contains('fog') || cond.contains('mist')) {
      return CupertinoIcons.cloud_fog_fill;
    }
    return CupertinoIcons.sun_max_fill;
  }
}
