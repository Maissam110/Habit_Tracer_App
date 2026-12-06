import 'package:flutter/material.dart';
import '../models/habit_item.dart';

/// Task 13: Detail Screen Implementation displaying complete item metadata
class DetailScreen extends StatefulWidget {
  final HabitItem habit;

  const DetailScreen({super.key, required this.habit});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  Widget build(BuildContext context) {
    final habit = widget.habit;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Habit Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.indigo.shade100,
                      child: const Icon(Icons.task_alt, color: Colors.indigo),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        habit.title,
                        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const Divider(height: 28),
                _buildInfoRow('Item ID', '#${habit.id}'),
                const SizedBox(height: 12),
                _buildInfoRow('Category', habit.category),
                const SizedBox(height: 12),
                _buildInfoRow('Schedule', habit.schedule),
                const SizedBox(height: 12),
                _buildInfoRow(
                  'Status',
                  habit.isCompleted ? 'Completed' : 'In Progress',
                ),
                const SizedBox(height: 16),
                const Text(
                  'Description',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 6),
                Text(
                  habit.description,
                  style: const TextStyle(fontSize: 15, height: 1.4),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () {
                      setState(() {
                        habit.isCompleted = !habit.isCompleted;
                      });
                    },
                    icon: Icon(habit.isCompleted ? Icons.undo : Icons.check_circle),
                    label: Text(
                      habit.isCompleted ? 'Mark as Incomplete' : 'Mark as Completed',
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500)),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
