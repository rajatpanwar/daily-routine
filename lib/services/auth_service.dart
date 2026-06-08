import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import 'database_service.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  final DatabaseService _dbService = DatabaseService();
  User? _currentUser;

  factory AuthService() {
    return _instance;
  }

  AuthService._internal();

  User? get currentUser => _currentUser;

  Future<void> loadCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('currentUserId');
    if (userId != null) {
      _currentUser = await _dbService.getUserById(userId);
    }
  }

  Future<bool> signup({
    required String name,
    required String email,
    required String password,
    required String confirmPassword,
    String? phoneNumber,
  }) async {
    if (password != confirmPassword) {
      return false;
    }

    final existingUser = await _dbService.getUser(email);
    if (existingUser != null) {
      return false; // User already exists
    }

    final user = User(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      email: email,
      password: password,
      phoneNumber: phoneNumber,
      createdAt: DateTime.now(),
    );

    await _dbService.insertUser(user);
    _currentUser = user;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('currentUserId', user.id);

    return true;
  }

  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final user = await _dbService.getUser(email);
    
    if (user == null || user.password != password) {
      return false;
    }

    _currentUser = user;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('currentUserId', user.id);

    return true;
  }

  Future<bool> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    final user = await _dbService.getUser(email);
    
    if (user == null) {
      return false;
    }

    final updatedUser = User(
      id: user.id,
      name: user.name,
      email: user.email,
      password: newPassword,
      phoneNumber: user.phoneNumber,
      createdAt: user.createdAt,
    );

    await _dbService.updateUser(updatedUser);
    return true;
  }

  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('currentUserId');
  }

  bool isLoggedIn() {
    return _currentUser != null;
  }
}
