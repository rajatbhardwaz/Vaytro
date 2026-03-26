// Mock data for travel planning. No API integration.
class MockPlans {
  static const List<String> destinations = [
    'Rajasthan',
    'Goa',
    'Kerala',
    'Himachal Pradesh',
    'Uttarakhand',
    'Ladakh',
    'Sikkim',
  ];

  static const List<String> interests = [
    'Heritage',
    'Beaches',
    'Adventure',
    'Nature',
    'Food',
    'Photography',
  ];

  /// Hardcoded places per interest (sample names).
  static const Map<String, List<String>> placesByInterest = {
    'Heritage': ['Amber Fort', 'City Palace', 'Hawa Mahal', 'Jaisalmer Fort'],
    'Beaches': ['Calangute', 'Palolem', 'Varkala', 'Gokarna'],
    'Adventure': ['Paragliding Bir', 'Trek Roopkund', 'Rafting Rishikesh'],
    'Nature': ['Munnar Hills', 'Valley of Flowers', 'Dal Lake'],
    'Food': ['Spice Market', 'Street Food Tour', 'Cooking Class'],
    'Photography': ['Sunrise Point', 'Lake View', 'Temple Complex'],
  };
}
