class AppConstants {
  static const String appName = 'HacKeys';
  static const String tagline = 'Report Issues. Make a Difference.';
  
  // API Constants
  static const String baseUrl = 'https://your-api-url.com';
  
  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String languageKey = 'selected_language';
  static const String userDataKey = 'user_data';
  
  // Departments
  static const List<String> departments = [
    'Roads & Transport',
    'Electricity Board',
    'Sanitation & Waste',
    'Water Supply',
    'Public Parks',
    'Law & Order',
    'Other',
  ];
  
  // Languages
  static const Map<String, String> languages = {
    'en': 'EN',
    'hi': 'हिं',
  };
}
