import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _usersKey = "users";

  /// Register new user
  static Future<String?> registerUser(
      String name, String email, String phone, String password) async {
    final prefs = await SharedPreferences.getInstance();

    // Get existing users
    final String? usersJson = prefs.getString(_usersKey);
    List users = usersJson != null ? jsonDecode(usersJson) : [];

    // Check if email already exists
    bool exists = users.any((u) => u["email"] == email);
    if (exists) return "Email already registered";

    // Save new user
    users.add({
      "name": name,
      "email": email,
      "phone": phone,
      "password": password,
    });

    await prefs.setString(_usersKey, jsonEncode(users));
    return null; // success
  }

  /// Login validation
  static Future<String?> loginUser(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final String? usersJson = prefs.getString(_usersKey);

    if (usersJson == null) return "No users found. Please register.";

    List users = jsonDecode(usersJson);
    final user = users.firstWhere(
      (u) => u["email"] == email && u["password"] == password,
      orElse: () => null,
    );

    if (user == null) return "Invalid credentials";

    return null; // success
  }
}
