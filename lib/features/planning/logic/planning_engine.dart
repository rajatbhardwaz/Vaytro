import 'package:vaytro/services/weather_service.dart';

import '../data/mock_plans.dart';

/// Mock structured plan object returned by PlanningEngine.
class PlanResult {
  PlanResult({
    required this.destination,
    required this.budget,
    required this.interests,
    required this.route,
    required this.topPlaces,
    required this.budgetBreakdown,
    required this.youMayAlsoLike,
    required this.weatherTemperature,
    required this.weatherCondition,
    required this.weatherSuggestion,
  });

  final String destination;
  final double budget;
  final List<String> interests;
  final List<String> route;
  final List<String> topPlaces;
  final Map<String, double> budgetBreakdown;
  final List<String> youMayAlsoLike;
  final int weatherTemperature;
  final String weatherCondition;
  final String weatherSuggestion;
}

/// Generates mock travel plans. No API, no GPS. Fetches weather and attaches to plan.
class PlanningEngine {
  final WeatherService _weatherService = WeatherService();

  Future<PlanResult> generate({
    required String destination,
    required double budget,
    required List<String> interests,
  }) async {
    final route = <String>[];
    final topPlaces = <String>[];
    final youMayAlsoLike = <String>[];

    for (final interest in interests) {
      final places = MockPlans.placesByInterest[interest] ?? [];
      if (places.isNotEmpty) {
        route.addAll(places.take(2));
        topPlaces.addAll(places.take(1));
      }
    }

    topPlaces.addAll(MockPlans.destinations.where((d) => d != destination).take(3));

    youMayAlsoLike.addAll(MockPlans.destinations.where((d) => d != destination).take(3));

    final perDay = budget / 3;
    final budgetBreakdown = <String, double>{
      'Accommodation': perDay * 0.4,
      'Transport': perDay * 0.25,
      'Food': perDay * 0.25,
      'Activities': perDay * 0.1,
    };

    final weather = await _weatherService.fetchWeather(destination);

    return PlanResult(
      destination: destination,
      budget: budget,
      interests: interests,
      route: route.isEmpty ? ['Day 1: Explore $destination', 'Day 2: Local attractions', 'Day 3: Departure'] : route,
      topPlaces: topPlaces.isEmpty ? ['Main City Center', 'Heritage Site', 'Market'] : topPlaces.take(3).toList(),
      budgetBreakdown: budgetBreakdown,
      youMayAlsoLike: youMayAlsoLike,
      weatherTemperature: weather.temperature,
      weatherCondition: weather.condition,
      weatherSuggestion: weather.suggestion,
    );
  }
}
