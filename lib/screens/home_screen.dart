import 'package:flutter/material.dart';
import '../models/habit_item.dart';
import '../services/storage_service.dart';
import '../widgets/settings_menu.dart';
import 'detail_screen.dart';

/// Task 11: Home Screen Implementation with Header Logo, Detail Navigation Icons & Local Storage Sync
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<HabitItem> _habits = [];

  @override
  void initState() {
    super.initState();
    _loadPersistedHabits();
  }

  void _loadPersistedHabits() {
    setState(() {
      _habits = StorageService.instance.getHabits();
    });
  }

  Future<void> _toggleHabit(HabitItem item) async {
    setState(() {
      item.isCompleted = !item.isCompleted;
    });
    await StorageService.instance.saveHabits(_habits);
  }

  Future<void> _deleteHabit(int index) async {
    setState(() {
      _habits.removeAt(index);
    });
    await StorageService.instance.saveHabits(_habits);
  }

  Future<void> _showAddHabitDialog() async {
    final titleController = TextEditingController();
    final descController = TextEditingController();
    String selectedCategory = 'Health';

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add New Habit'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: const InputDecoration(
                  labelText: 'Habit Title',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descController,
                decoration: const InputDecoration(
                  labelText: 'Description',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(),
                ),
                items: const ['Health', 'Learning', 'Fitness', 'Productivity']
                    .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                    .toList(),
                onChanged: (val) {
                  if (val != null) {
                    setDialogState(() => selectedCategory = val);
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () async {
                if (titleController.text.trim().isEmpty) return;
                final newItem = HabitItem(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  title: titleController.text.trim(),
                  description: descController.text.trim().isEmpty
                      ? 'Custom daily habit saved to local storage.'
                      : descController.text.trim(),
                  category: selectedCategory,
                  schedule: 'Daily • 9:00 AM',
                );
                setState(() {
                  _habits.add(newItem);
                });
                await StorageService.instance.saveHabits(_habits);
                if (context.mounted) Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String username = StorageService.instance.getCurrentUsername();

    return Scaffold(
      drawer: const SettingsMenuDrawer(),
      appBar: AppBar(
        // Logo in App Header (Task 12: home-screen-evidence.png)
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.indigo,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.track_changes, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            const Text(
              'HabitPulse',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.cloud_download_outlined),
            tooltip: 'Explore API Habits',
            onPressed: () async {
              await Navigator.pushNamed(context, '/api-explore');
              _loadPersistedHabits();
            },
          ),
          // Settings Menu Icon (Task 22: evidence-menu-icon.png)
          const SettingsPopupMenuButton(),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.indigo.withOpacity(0.08),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello, $username',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_habits.where((h) => h.isCompleted).length} of ${_habits.length} habits completed today',
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                  ],
                ),
                Chip(
                  avatar: const Icon(Icons.storage, size: 16),
                  label: Text('${_habits.length} Saved'),
                ),
              ],
            ),
          ),
          Expanded(
            child: _habits.isEmpty
                ? const Center(
                    child: Text('No habits yet. Tap + Add Habit to create one!'),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: _habits.length,
                    itemBuilder: (context, index) {
                      final habit = _habits[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: Checkbox(
                            value: habit.isCompleted,
                            onChanged: (_) => _toggleHabit(habit),
                          ),
                          title: Text(
                            habit.title,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              decoration: habit.isCompleted
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          subtitle: Text('${habit.category} • ${habit.schedule}'),
                          // Detail Navigation Icon (Task 14: evidence-detail-navigation.png)
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.info_outline, color: Colors.indigo),
                                tooltip: 'View Details',
                                onPressed: () async {
                                  await Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => DetailScreen(habit: habit),
                                    ),
                                  );
                                  await StorageService.instance.saveHabits(_habits);
                                  _loadPersistedHabits();
                                },
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                                tooltip: 'Delete Habit',
                                onPressed: () => _deleteHabit(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddHabitDialog,
        icon: const Icon(Icons.add),
        label: const Text('Add Habit'),
      ),
    );
  }
}
