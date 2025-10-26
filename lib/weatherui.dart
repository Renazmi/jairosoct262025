import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';

class WeatherUI extends StatefulWidget {
  const WeatherUI({super.key});

  @override
  State<WeatherUI> createState() => _WeatherUIState();
}

class _WeatherUIState extends State<WeatherUI> {
  final String apiKey = '282a9bc7fde89a5a586253181cbcbbc9';
  Map<String, dynamic>? weatherData;
  List<Map<String, dynamic>>? forecastData;
  bool isLoading = true;
  String? errorMessage;
  String currentLocation = '';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      
      if (permission == LocationPermission.whileInUse || permission == LocationPermission.always) {
        Position position = await Geolocator.getCurrentPosition();
        await _getWeatherData(position.latitude, position.longitude);
      } else {
        // Default to Tarlac City if location permission is denied
        await _searchLocationByName('Tarlac City');
      }
    } catch (e) {
      // Default to Tarlac City if there's an error
      await _searchLocationByName('Tarlac City');
    }
  }

  Future<void> _searchLocationByName(String cityName) async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });

      // Get coordinates for the city
      final geocodingResponse = await http.get(Uri.parse(
        'https://api.openweathermap.org/geo/1.0/direct?q=$cityName&limit=1&appid=$apiKey'
      ));

      if (geocodingResponse.statusCode == 200) {
        final geocodingData = json.decode(geocodingResponse.body);
        if (geocodingData.isNotEmpty) {
          final lat = geocodingData[0]['lat'];
          final lon = geocodingData[0]['lon'];
          await _getWeatherData(lat, lon);
        } else {
          setState(() {
            isLoading = false;
            errorMessage = 'Location not found';
          });
        }
      } else {
        setState(() {
          isLoading = false;
          errorMessage = 'Failed to find location';
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Error: $e';
      });
    }
  }

  Future<void> _getWeatherData(double lat, double lon) async {
    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });

      // Get current weather
      final weatherResponse = await http.get(Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&appid=$apiKey&units=metric'
      ));

      // Get 5-day forecast
      final forecastResponse = await http.get(Uri.parse(
        'https://api.openweathermap.org/data/2.5/forecast?lat=$lat&lon=$lon&appid=$apiKey&units=metric'
      ));

      if (weatherResponse.statusCode == 200 && forecastResponse.statusCode == 200) {
        final weatherJson = json.decode(weatherResponse.body);
        final forecastJson = json.decode(forecastResponse.body);

        // Get location name
        final geocodingResponse = await http.get(Uri.parse(
          'https://api.openweathermap.org/geo/1.0/reverse?lat=$lat&lon=$lon&limit=1&appid=$apiKey'
        ));

        String locationName = 'Current Location';
        if (geocodingResponse.statusCode == 200) {
          final geocodingData = json.decode(geocodingResponse.body);
          if (geocodingData.isNotEmpty) {
            locationName = geocodingData[0]['name'] ?? 'Current Location';
          }
        }

        // Process forecast data
        Map<String, Map<String, dynamic>> dailyData = {};
        for (var item in forecastJson['list']) {
          final date = DateTime.parse(item['dt_txt']);
          final day = DateFormat('yyyy-MM-dd').format(date);
          
          if (!dailyData.containsKey(day)) {
            dailyData[day] = {
              'date': date,
              'temp': item['main']['temp'],
              'description': item['weather'][0]['description'],
              'icon': item['weather'][0]['icon'],
              'humidity': item['main']['humidity'],
              'wind': item['wind']['speed'],
            };
          }
        }

        setState(() {
          weatherData = weatherJson;
          forecastData = dailyData.values.cast<Map<String, dynamic>>().toList();
          currentLocation = locationName;
          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
          errorMessage = 'Failed to load weather data';
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Error: $e';
      });
    }
  }

  Future<void> _searchLocation() async {
    if (_searchController.text.isEmpty) return;

    try {
      setState(() {
        isLoading = true;
        errorMessage = null;
      });

      // Get coordinates for the searched location
      final geocodingResponse = await http.get(Uri.parse(
        'https://api.openweathermap.org/geo/1.0/direct?q=${_searchController.text}&limit=1&appid=$apiKey'
      ));

      if (geocodingResponse.statusCode == 200) {
        final geocodingData = json.decode(geocodingResponse.body);
        if (geocodingData.isNotEmpty) {
          final lat = geocodingData[0]['lat'];
          final lon = geocodingData[0]['lon'];
          await _getWeatherData(lat, lon);
        } else {
          setState(() {
            isLoading = false;
            errorMessage = 'Location not found';
          });
        }
      } else {
        setState(() {
          isLoading = false;
          errorMessage = 'Failed to find location';
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
        errorMessage = 'Error: $e';
      });
    }
  }

  String _getWeatherIcon(String iconCode) {
    switch (iconCode) {
      case '01d': return '☀️';
      case '01n': return '🌙';
      case '02d': return '⛅';
      case '02n': return '☁️';
      case '03d':
      case '03n': return '☁️';
      case '04d':
      case '04n': return '☁️';
      case '09d':
      case '09n': return '🌧️';
      case '10d': return '🌦️';
      case '10n': return '🌧️';
      case '11d':
      case '11n': return '⛈️';
      case '13d':
      case '13n': return '❄️';
      case '50d':
      case '50n': return '🌫️';
      default: return '🌤️';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.topRight,
            colors: [
              Color(0xFF5EE6EC),
              Color(0xFF0857C2),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(24),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Expanded(
                      child: Text(
                        'Weather',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    const SizedBox(width: 48), // Balance the back button
                  ],
                ),
              ),
              
              // Weather Content
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      topRight: Radius.circular(30),
                    ),
                  ),
                  child: isLoading
                      ? _buildLoadingScreen()
                      : errorMessage != null
                          ? _buildErrorScreen()
                          : _buildWeatherContent(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoadingScreen() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(
            valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF0857C2)),
          ),
          SizedBox(height: 16),
          Text(
            'Loading weather data...',
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorScreen() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.grey[400],
            ),
            const SizedBox(height: 16),
            Text(
              errorMessage!,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _getCurrentLocation,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF0857C2),
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 20),
          
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[300]!),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: const InputDecoration(
                      hintText: 'Search for a city...',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                      prefixIcon: Icon(Icons.search, color: Colors.grey),
                    ),
                    onSubmitted: (_) => _searchLocation(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.search, color: Color(0xFF0857C2)),
                  onPressed: _searchLocation,
                ),
                IconButton(
                  icon: const Icon(Icons.my_location, color: Color(0xFF0857C2)),
                  onPressed: _getCurrentLocation,
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 24),
          
          // Current Weather Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF5EE6EC),
                  Color(0xFF0857C2),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              children: [
                // Location
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.location_on, color: Colors.white, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      currentLocation,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: 20),
                
                // Main Weather Info
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Temperature and Description
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${weatherData!['main']['temp'].round()}°C',
                            style: const TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            weatherData!['weather'][0]['description'].toString().toUpperCase(),
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    // Weather Icon
                    Text(
                      _getWeatherIcon(weatherData!['weather'][0]['icon']),
                      style: const TextStyle(fontSize: 64),
                    ),
                  ],
                ),
                
                const SizedBox(height: 24),
                
                // Weather Details
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildWeatherDetail('Humidity', '${weatherData!['main']['humidity']}%', Icons.water_drop),
                    _buildWeatherDetail('Wind', '${weatherData!['wind']['speed']} m/s', Icons.air),
                    _buildWeatherDetail('Feels Like', '${weatherData!['main']['feels_like'].round()}°C', Icons.thermostat),
                  ],
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 32),
          
          // 5-Day Forecast
          const Text(
            '5-Day Forecast',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Forecast Cards
          if (forecastData != null) ...[
            ...forecastData!.map((day) => _buildForecastCard(day)),
          ],
          
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildWeatherDetail(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 24),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.white70,
          ),
        ),
      ],
    );
  }

  Widget _buildForecastCard(Map<String, dynamic> day) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          // Day
          Expanded(
            flex: 2,
            child: Text(
              DateFormat('EEE, MMM d').format(day['date']),
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          
          // Weather Icon
          Expanded(
            flex: 1,
            child: Center(
              child: Text(
                _getWeatherIcon(day['icon']),
                style: const TextStyle(fontSize: 32),
              ),
            ),
          ),
          
          // Temperature
          Expanded(
            flex: 1,
            child: Text(
              '${day['temp'].round()}°C',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
} 