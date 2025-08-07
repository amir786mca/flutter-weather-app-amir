import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:myapp/models/weather_model.dart';

class WeatherServices {
  final String apiKey = '602852a6c46dafc7c06f1553317c5c76';

  Future<WeatherModel> fetchWeather(String cityName) async {
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$apiKey');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return WeatherModel.fromJson(jsonDecode(response.body));
    } else {
      // 🐞 Debug print for error handling
      print('API Error [${response.statusCode}]: ${response.body}');
      throw Exception('Error fetching weather data for "$cityName"');
    }
  }
}
