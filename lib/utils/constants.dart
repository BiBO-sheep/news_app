import 'package:flutter_dotenv/flutter_dotenv.dart';

class Constant {
  static const String basedUrl = 'https://newsapi.org/v2';

  static String get apiKey => dotenv.env['API_KEY'] ?? '';

  // endpoints
  static const String topHeadLines = '/top-headlines';
  static const String everything = '/everything';

  // categories
  static const List<String> categories = [
    'general',
    'business',
    'entertainment',
    'health',
    'science',
    'sports',
    'technology',
  ];

  static const String country = 'us';

  static const String nameApp = 'News App';
}
