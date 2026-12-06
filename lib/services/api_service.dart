import 'dart:convert';
import 'package:http/http.dart' as http;

/// Task 19: External REST API Integration Service
class ApiRecommendation {
  final int id;
  final String title;
  final bool completed;
  final String category;

  ApiRecommendation({
    required this.id,
    required this.title,
    required this.completed,
    required this.category,
  });

  factory ApiRecommendation.fromJson(Map<String, dynamic> json) {
    final int id = json['id'] as int? ?? 1;
    const List<String> categories = ['Productivity', 'Wellness', 'Mindfulness', 'Fitness'];
    return ApiRecommendation(
      id: id,
      title: _capitalize(json['title'] as String? ?? 'Daily Focus Session'),
      completed: json['completed'] as bool? ?? false,
      category: categories[id % categories.length],
    );
  }

  static String _capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }
}

class ApiService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/todos?_limit=12';

  Future<List<ApiRecommendation>> fetchSuggestedHabits() async {
    final Uri uri = Uri.parse(_baseUrl);
    final http.Response response = await http.get(
      uri,
      headers: {'Accept': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
      return data
          .map((item) => ApiRecommendation.fromJson(item as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load API data (HTTP ${response.statusCode})');
    }
  }
}
