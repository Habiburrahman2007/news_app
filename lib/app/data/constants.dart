import 'package:flutter_dotenv/flutter_dotenv.dart';

class Endpoints {
  static String get baseUrl => dotenv.env['NEWS_API_BASE_URL'] ?? '';
  static String get apiKey => dotenv.env['NEWS_API_KEY'] ?? '';
}