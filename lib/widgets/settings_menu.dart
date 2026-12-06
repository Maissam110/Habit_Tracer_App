import 'package:flutter/material.dart';
import '../services/storage_service.dart';

/// Task 21: Settings Menu Implementation (Drawer + Popup Menu)
class SettingsMenuDrawer extends StatelessWidget {
  const SettingsMenuDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final String username = StorageService.instance.getCurrentUsername();
    final String email = StorageService.instance.getCurrentUserEmail();

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.indigo),
            currentAccountPicture: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.track_changes, color: Colors.indigo, size: 32),
            ),
            accountName: Text(
              username,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(email),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home Dashboard'),
            subtitle: const Text('Daily habits & local persistence'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/home');
            },
          ),
          ListTile(
            leading: const Icon(Icons.cloud_download_outlined),
            title: const Text('Explore API Ideas'),
            subtitle: const Text('Fetch live habits from REST API'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/api-explore');
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Account & App Settings'),
            subtitle: const Text('Profile, theme & storage inspector'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/settings');
            },
          ),
          ListTile(
            leading: const Icon(Icons.notifications_active_outlined),
            title: const Text('Notification Preferences'),
            subtitle: const Text('Configure reminders & test alerts'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/notifications');
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.redAccent),
            title: const Text('Log Out', style: TextStyle(color: Colors.redAccent)),
            onTap: () async {
              await StorageService.instance.logout();
              if (context.mounted) {
                Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
              }
            },
          ),
        ],
      ),
    );
  }
}

/// Reusable AppBar Settings Menu Icon Button for Task 22 & Task 23 screenshots
class SettingsPopupMenuButton extends StatelessWidget {
  const SettingsPopupMenuButton({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.settings),
      tooltip: 'Settings Menu',
      onSelected: (String route) async {
        if (route == '/logout') {
          await StorageService.instance.logout();
          if (context.mounted) {
            Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
          }
        } else {
          Navigator.pushNamed(context, route);
        }
      },
      itemBuilder: (BuildContext context) => const [
        PopupMenuItem<String>(
          value: '/settings',
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.tune),
            title: Text('General Settings'),
          ),
        ),
        PopupMenuItem<String>(
          value: '/notifications',
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.notifications_outlined),
            title: Text('Notifications'),
          ),
        ),
        PopupMenuItem<String>(
          value: '/api-explore',
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.api),
            title: Text('API Integrations'),
          ),
        ),
        PopupMenuDivider(),
        PopupMenuItem<String>(
          value: '/logout',
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text('Log Out', style: TextStyle(color: Colors.red)),
          ),
        ),
      ],
    );
  }
}
