import 'package:flutter/material.dart';
import '../models/habit_item.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

/// Task 19 & Task 20: External API UX Screen displaying fetched JSONPlaceholder items
class ApiExploreScreen extends StatefulWidget {
  const ApiExploreScreen({super.key});

  @override
  State<ApiExploreScreen> createState() => _ApiExploreScreenState();
}

class _ApiExploreScreenState extends State<ApiExploreScreen> {
  final ApiService _apiService = ApiService();
  late Future<List<ApiRecommendation>> _futureRecommendations;

  @override
  void initState() {
    super.initState();
    _futureRecommendations = _apiService.fetchSuggestedHabits();
  }

  Future<void> _addRecommendationToLocalHabits(ApiRecommendation item) async {
    final List<HabitItem> current = StorageService.instance.getHabits();
    current.add(
      HabitItem(
        id: 'api_${item.id}_${DateTime.now().second}',
        title: item.title,
        description: 'Imported from external REST API (jsonplaceholder.typicode.com).',
        category: item.category,
        schedule: 'Daily • Flexible',
        isCompleted: item.completed,
      ),
    );
    await StorageService.instance.saveHabits(current);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Added "${item.title}" to your saved habits!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore API Habit Ideas'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _futureRecommendations = _apiService.fetchSuggestedHabits();
              });
            },
          ),
        ],
      ),
      body: FutureBuilder<List<ApiRecommendation>>(
        future: _futureRecommendations,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Text(
                  'API Error: ${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            );
          }

          final items = snapshot.data ?? [];
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final rec = items[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text('#${rec.id}'),
                  ),
                  title: Text(
                    rec.title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text('Category: ${rec.category} • Source: REST API'),
                  trailing: IconButton(
                    icon: const Icon(Icons.add_circle_outline, color: Colors.indigo),
                    tooltip: 'Save to My Habits',
                    onPressed: () => _addRecommendationToLocalHabits(rec),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
