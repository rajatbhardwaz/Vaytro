/// Mock weather data returned by [WeatherService].
class WeatherData {
  const WeatherData({
    required this.temperature,
    required this.condition,
    required this.suggestion,
  });

  final int temperature;
  final String condition;
  final String suggestion;
}

/// Mock weather service. Returns deterministic data based on [destination].
class WeatherService {
  Future<WeatherData> fetchWeather(String destination) async {
    final seeded = _Seeded(destination: destination);
    final temp = seeded.nextInt(35) + 10;
    final conditions = ['Sunny', 'Rainy', 'Cloudy'];
    final condition = conditions[seeded.nextInt(conditions.length)];

    String suggestion;
    if (temp > 35) {
      suggestion =
          'Hot conditions expected. Plan early morning outdoor activities.';
    } else if (condition == 'Rainy') {
      suggestion = 'Rain expected. Keep indoor backups ready.';
    } else if (temp < 15) {
      suggestion =
          'Cold weather. Pack warm clothes and limit night outings.';
    } else {
      suggestion =
          'Pleasant weather. Ideal for sightseeing and walking tours.';
    }

    return WeatherData(
      temperature: temp,
      condition: condition,
      suggestion: suggestion,
    );
  }
}

class _Seeded {
  _Seeded({required String destination}) : _n = destination.hashCode & 0x7FFFFFFF;

  int _n;

  int nextInt(int max) {
    if (max <= 0) return 0;
    _n = (0x41C64E6D * _n + 0x3039) & 0x7FFFFFFF;
    return _n % max;
  }
}
