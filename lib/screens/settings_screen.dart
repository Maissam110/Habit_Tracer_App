import 'dart:convert';
import 'package:flutter/material.dart';
import '../services/storage_service.dart';

/// Task 24: Settings Screen Implementation + Local Storage Inspector for Task 17 & 18 Evidence
class SettingsScreen extends StatefulWidget {
  final ValueChanged<bool> onThemeChanged;

  const SettingsScreen({super.key, required this.onThemeChanged});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late TextEditingController _nameController;
  late bool _darkMode;
  late String _reminderFrequency;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(
      text: StorageService.instance.getCurrentUsername(),
    );
    _darkMode = StorageService.instance.getDarkMode();
    _reminderFrequency = StorageService.instance.getReminderFrequency();
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _saveSettings() async {
    await StorageService.instance.updateUsername(_nameController.text);
    await StorageService.instance.setReminderFrequency(_reminderFrequency);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Settings saved to local storage!')),
      );
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final Map<String, Object?> storageSnapshot = StorageService.instance.dumpAllStorage();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Profile & Preferences',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: _nameController,
            decoration: const InputDecoration(
              labelText: 'Display Name',
              prefixIcon: Icon(Icons.person_outline),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            value: _reminderFrequency,
            decoration: const InputDecoration(
              labelText: 'Default Habit Frequency',
              prefixIcon: Icon(Icons.repeat),
              border: OutlineInputBorder(),
            ),
            items: const ['Daily', 'Weekdays', 'Weekly']
                .map((freq) => DropdownMenuItem(value: freq, child: Text(freq)))
                .toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() => _reminderFrequency = value);
              }
            },
          ),
          const SizedBox(height: 12),
          SwitchListTile(
            title: const Text('Dark Theme'),
            subtitle: const Text('Enable dark appearance across the app'),
            secondary: const Icon(Icons.dark_mode_outlined),
            value: _darkMode,
            onChanged: (bool val) {
              setState(() => _darkMode = val);
              widget.onThemeChanged(val);
            },
          ),
          ListTile(
            leading: const Icon(Icons.notifications_outlined),
            title: const Text('Notification Settings'),
            subtitle: const Text('Manage reminder alerts and test push notifications'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.pushNamed(context, '/notifications'),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: _saveSettings,
            icon: const Icon(Icons.save),
            label: const Text('Save Settings'),
          ),
          const Divider(height: 36),

          // Local Storage Inspector (Useful for Task 17 & Task 18 Screenshots)
          const Text(
            'Local Storage Inspector (SharedPreferences)',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.grey.shade900,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SelectableText(
              const JsonEncoder.withIndent('  ').convert(storageSnapshot),
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                color: Colors.greenAccent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
