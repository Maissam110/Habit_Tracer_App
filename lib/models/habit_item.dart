class HabitItem {
  final String id;
  final String title;
  final String description;
  final String category;
  final String schedule;
  bool isCompleted;

  HabitItem({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.schedule,
    this.isCompleted = false,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'schedule': schedule,
      'isCompleted': isCompleted,
    };
  }

  factory HabitItem.fromJson(Map<String, dynamic> json) {
    return HabitItem(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String? ?? 'Wellness',
      schedule: json['schedule'] as String? ?? 'Daily - 8:00 AM',
      isCompleted: json['isCompleted'] as bool? ?? false,
    );
  }
}
