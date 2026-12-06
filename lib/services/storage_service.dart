import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/habit_item.dart';

/// Task 16: Local Storage Implementation using SharedPreferences
class StorageService {
  StorageService._();
  static final StorageService instance = StorageService._();

  late SharedPreferences _prefs;

  static const String _keyUsers = 'registered_users';
  static const String _keyCurrentUser = 'current_user_email';
  static const String _keyCurrentUsername = 'current_username';
  static const String _keyHabits = 'persisted_habits';
  static const String _keyNotificationsEnabled = 'notifications_enabled';
  static const String _keyReminderTime = 'notification_reminder_time';
  static const String _keyReminderFrequency = 'notification_frequency';
  static const String _keyDarkMode = 'dark_mode_enabled';

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
    // Seed initial items if storage is empty so front-end + storage evidence is immediately visible
    if (!_prefs.containsKey(_keyHabits)) {
      await saveHabits([
        HabitItem(
          id: '101',
          title: 'Morning Hydration (500ml Water)',
          description: 'Drink a full glass of water right after waking up to kickstart metabolism and hydration.',
          category: 'Health',
          schedule: 'Daily • 7:30 AM',
          isCompleted: true,
        ),
        HabitItem(
          id: '102',
          title: '20-Minute Focused Reading',
          description: 'Read technical or non-fiction material without phone distractions.',
          category: 'Learning',
          schedule: 'Daily • 8:30 PM',
          isCompleted: false,
        ),
        HabitItem(
          id: '103',
          title: 'Evening Walk & Stretch',
          description: 'Complete at least 3,000 evening steps followed by 5 minutes of mobility stretching.',
          category: 'Fitness',
          schedule: 'Mon, Wed, Fri • 6:00 PM',
          isCompleted: false,
        ),
      ]);
    }
  }

  // --- Authentication Persistence ---
  Future<bool> registerUser({
    required String username,
    required String email,
    required String password,
  }) async {
    final Map<String, dynamic> users = getRegisteredUsers();
    final String normalizedEmail = email.trim().toLowerCase();

    if (users.containsKey(normalizedEmail)) {
      return false; // User already exists
    }

    users[normalizedEmail] = {
      'username': username.trim(),
      'email': normalizedEmail,
      'password': password,
    };

    await _prefs.setString(_keyUsers, jsonEncode(users));
    await _prefs.setString(_keyCurrentUser, normalizedEmail);
    await _prefs.setString(_keyCurrentUsername, username.trim());
    return true;
  }

  Future<bool> loginUser({
    required String email,
    required String password,
  }) async {
    final Map<String, dynamic> users = getRegisteredUsers();
    final String normalizedEmail = email.trim().toLowerCase();

    // Allow demo credentials or any registered account
    if (normalizedEmail == 'demo@habitpulse.app' && password == 'password123') {
      await _prefs.setString(_keyCurrentUser, normalizedEmail);
      await _prefs.setString(_keyCurrentUsername, 'Demo User');
      return true;
    }

    if (!users.containsKey(normalizedEmail)) {
      return false;
    }

    final Map<String, dynamic> userRecord = users[normalizedEmail] as Map<String, dynamic>;
    if (userRecord['password'] == password) {
      await _prefs.setString(_keyCurrentUser, normalizedEmail);
      await _prefs.setString(_keyCurrentUsername, userRecord['username'] as String? ?? 'Learner');
      return true;
    }

    return false;
  }

  Future<void> logout() async {
    await _prefs.remove(_keyCurrentUser);
  }

  bool isLoggedIn() => _prefs.containsKey(_keyCurrentUser);

  String getCurrentUserEmail() => _prefs.getString(_keyCurrentUser) ?? 'learner@habitpulse.app';

  String getCurrentUsername() => _prefs.getString(_keyCurrentUsername) ?? 'Flutter Learner';

  Future<void> updateUsername(String newName) async {
    await _prefs.setString(_keyCurrentUsername, newName.trim());
  }

  Map<String, dynamic> getRegisteredUsers() {
    final String? raw = _prefs.getString(_keyUsers);
    if (raw == null || raw.isEmpty) return {};
    return jsonDecode(raw) as Map<String, dynamic>;
  }

  // --- Habits / Items Local Persistence ---
  List<HabitItem> getHabits() {
    final String? raw = _prefs.getString(_keyHabits);
    if (raw == null || raw.isEmpty) return [];
    final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((item) => HabitItem.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<void> saveHabits(List<HabitItem> habits) async {
    final String encoded = jsonEncode(habits.map((h) => h.toJson()).toList());
    await _prefs.setString(_keyHabits, encoded);
  }

  String getRawHabitsJson() {
    return _prefs.getString(_keyHabits) ?? '[]';
  }

  // --- Settings & Notification Preferences ---
  bool getNotificationsEnabled() => _prefs.getBool(_keyNotificationsEnabled) ?? true;

  Future<void> setNotificationsEnabled(bool enabled) async {
    await _prefs.setBool(_keyNotificationsEnabled, enabled);
  }

  String getReminderTime() => _prefs.getString(_keyReminderTime) ?? '08:00 AM';

  Future<void> setReminderTime(String time) async {
    await _prefs.setString(_keyReminderTime, time);
  }

  String getReminderFrequency() => _prefs.getString(_keyReminderFrequency) ?? 'Daily';

  Future<void> setReminderFrequency(String frequency) async {
    await _prefs.setString(_keyReminderFrequency, frequency);
  }

  bool getDarkMode() => _prefs.getBool(_keyDarkMode) ?? false;

  Future<void> setDarkMode(bool enabled) async {
    await _prefs.setBool(_keyDarkMode, enabled);
  }

  /// Returns a complete snapshot of all SharedPreferences keys & values for Task 17/18 evidence
  Map<String, Object?> dumpAllStorage() {
    final Map<String, Object?> snapshot = {};
    for (final String key in _prefs.getKeys()) {
      snapshot[key] = _prefs.get(key);
    }
    return snapshot;
  }
}
