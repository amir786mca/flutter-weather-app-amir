import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:myapp/provider/weather_provider.dart';
import 'package:myapp/widgets/weather_card.dart';
import 'package:provider/provider.dart';

class HomeScreens extends StatefulWidget {
  const HomeScreens({super.key});

  @override
  State<HomeScreens> createState() => _HomeScreensState();
}

class _HomeScreensState extends State<HomeScreens> {
  final TextEditingController _cityNameController = TextEditingController();

  void _getWeatherData() {
    final provider = Provider.of<WeatherProvider>(context, listen: false);
    final cityName = _cityNameController.text.trim();

    if (cityName.isNotEmpty) {
      provider.getWeatherData(cityName);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a city name')),
      );
    }
  }

  /// Return Lottie file path based on description
  String getLottiePath(String? description) {
    description = description?.toLowerCase();
    if (description == null) return 'assets/sunny.json'; // fallback

    if (description.contains('clear') || description.contains('sun')) {
      return 'assets/sunny.json';
    } else if (description.contains('rain')) {
      return 'assets/rain.json';
    } else if (description.contains('cloudy')) {
      return 'assets/cloudy.json';
    } else if (description.contains('snowfall')) {
      return 'assets/snowfall.json';
    } else {
      return 'assets/sunny.json'; // fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final weather = weatherProvider.weatherModel;
    final description = weather?.description.toLowerCase();

    LinearGradient backgroundGradient;

    if (description != null && description.contains('rain')) {
      backgroundGradient = const LinearGradient(
        colors: [Colors.grey, Colors.blueGrey],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else if (description != null && description.contains('clear')) {
      backgroundGradient = const LinearGradient(
        colors: [Colors.orangeAccent, Colors.blueAccent],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    } else {
      backgroundGradient = const LinearGradient(
        colors: [Colors.blue, Colors.white],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      );
    }

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(gradient: backgroundGradient),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const Text(
                'Weather App',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 25),
              TextField(
                controller: _cityNameController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'Enter City Name',
                  hintStyle: const TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: const Color.fromARGB(99, 255, 255, 255),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _getWeatherData,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: const Color.fromARGB(255, 68, 255, 77),
                ),
                child: const Text('Get Weather'),
              ),
              const SizedBox(height: 20),

              if (weatherProvider.isLoading)
                const CircularProgressIndicator(),

              if (weather != null) ...[
                const SizedBox(height: 20),

                // Weather Icon (Lottie animation)
                SizedBox(
                  height: 150,
                  width: 150,
                  child: Lottie.asset(
                    getLottiePath(weather.description),
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.error, color: Colors.red),
                  ),
                ),

                const SizedBox(height: 10),
                WeatherCard(weatherModel: weather),
                const SizedBox(height: 10),
                Text(
                  weather.cityName,
                  style: const TextStyle(color: Colors.white, fontSize: 24),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
