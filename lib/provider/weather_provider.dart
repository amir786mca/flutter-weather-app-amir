import 'package:flutter/material.dart';
import 'package:myapp/models/weather_model.dart';
import 'package:myapp/services/weather_services.dart';

class WeatherProvider with ChangeNotifier {
  final WeatherServices _weatherServices = WeatherServices();

  WeatherModel? _weatherModel;
  bool _isLoading = false;
  String? _error;

  WeatherModel? get weatherModel => _weatherModel;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> getWeatherData(String cityName) async {
    try {
      _isLoading = true;
      _weatherModel = null;
      _error = null;
      notifyListeners();

      final weather = await _weatherServices.fetchWeather(cityName);

      _weatherModel = weather;
    } catch (e) {
      _error = e.toString();
      print('WeatherProvider Error: $_error'); // 👈 For Debugging
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
