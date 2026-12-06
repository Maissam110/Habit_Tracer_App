import 'package:flutter/material.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';

/// Task 26, 27 & 28: Notifications Configuration & Test Notification Trigger Screen
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late bool _notificationsEnabled;
  late String _reminderTime;
  late String _frequency;

  @override
  void initState() {
    super.initState();
    _notificationsEnabled = StorageService.instance.getNotificationsEnabled();
    _reminderTime = StorageService.instance.getReminderTime();
    _frequency = StorageService.instance.getReminderFrequency();
  }

  Future<void> _pickTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 8, minute: 0),
    );
    if (picked != null && mounted) {
      final String formatted = picked.format(context);
      setState(() => _reminderTime = formatted);
      await StorageService.instance.setReminderTime(formatted);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notification Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: SwitchListTile(
              title: const Text(
                'Enable App Notifications',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: const Text('Allow daily habit reminders and test alerts'),
              secondary: const Icon(Icons.notifications_active, color: Colors.indigo),
              value: _notificationsEnabled,
              onChanged: (bool value) async {
                setState(() => _notificationsEnabled = value);
                await StorageService.instance.setNotificationsEnabled(value);
              },
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                ListTile(
                  enabled: _notificationsEnabled,
                  leading: const Icon(Icons.access_time),
                  title: const Text('Daily Reminder Time'),
                  subtitle: Text(_reminderTime),
                  trailing: OutlinedButton(
                    onPressed: _notificationsEnabled ? _pickTime : null,
                    child: const Text('Change'),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  enabled: _notificationsEnabled,
                  leading: const Icon(Icons.calendar_today_outlined),
                  title: const Text('Reminder Frequency'),
                  trailing: DropdownButton<String>(
                    value: _frequency,
                    onChanged: _notificationsEnabled
                        ? (String? val) async {
                            if (val != null) {
                              setState(() => _frequency = val);
                              await StorageService.instance.setReminderFrequency(val);
                            }
                          }
                        : null,
                    items: const ['Daily', 'Weekdays', 'Weekly']
                        .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                        .toList(),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Task 28: Trigger Test Notification Alert
          FilledButton.icon(
            onPressed: _notificationsEnabled
                ? () async {
                    await NotificationService.instance.triggerTestNotification(
                      context: context,
                      title: 'HabitPulse Reminder',
                      body: 'Time for your $_frequency habit check-in ($_reminderTime)!',
                    );
                  }
                : null,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            icon: const Icon(Icons.send),
            label: const Text('Send Test Notification'),
          ),
        ],
      ),
    );
  }
}
