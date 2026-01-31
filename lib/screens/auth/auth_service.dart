import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../../models/user_model.dart';

class AuthService extends ChangeNotifier {
  static const String _currentUserKey = 'current_user';
  static const String _usersKey = 'users_list';
  static const String _isLoggedInKey = 'is_logged_in';
  
  UserModel? _currentUser;
  UserModel? get currentUser => _currentUser;
  
  bool _isLoggedIn = false;
  bool get isLoggedIn => _isLoggedIn;

  AuthService() {
    _loadCurrentUser();
  }

  // Load current user from local storage
  Future<void> _loadCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool(_isLoggedInKey) ?? false;
      
      if (isLoggedIn) {
        final userJson = prefs.getString(_currentUserKey);
        if (userJson != null) {
          final userMap = jsonDecode(userJson) as Map<String, dynamic>;
          _currentUser = UserModel.fromMap(userMap);
          _isLoggedIn = true;
          notifyListeners();
        }
      }
    } catch (e) {
      print('Error loading user data: $e');
    }
  }

  // Sign in with email and password
  Future<bool> signInWithEmailAndPassword(String email, String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final usersJson = prefs.getString(_usersKey) ?? '[]';
      final usersList = jsonDecode(usersJson) as List;
      
      // Find user with matching email and password
      final userMap = usersList.firstWhere(
        (user) => user['email'] == email && user['password'] == password,
        orElse: () => null,
      );
      
      if (userMap != null) {
        _currentUser = UserModel.fromMap(userMap as Map<String, dynamic>);
        _isLoggedIn = true;
        
        // Save current session
        await prefs.setBool(_isLoggedInKey, true);
        await prefs.setString(_currentUserKey, jsonEncode(_currentUser!.toMap()));
        
        notifyListeners();
        return true;
      } else {
        throw Exception('Invalid email or password');
      }
    } catch (e) {
      print('Sign in error: $e');
      return false;
    }
  }

  // Create user with email and password
  Future<bool> createUserWithEmailAndPassword(String email, String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final usersJson = prefs.getString(_usersKey) ?? '[]';
      final usersList = jsonDecode(usersJson) as List;
      
      // Check if user already exists
      final existingUser = usersList.any((user) => user['email'] == email);
      if (existingUser) {
        throw Exception('User with this email already exists');
      }
      
      // Create new user
      final newUser = UserModel(
        uid: DateTime.now().millisecondsSinceEpoch.toString(),
        fullName: email.split('@')[0].toUpperCase(),
        email: email,
        mobile: null,
        dateOfBirth: null,
        address: null,
        isVerified: false,
        createdAt: DateTime.now(),
        password: password,
      );
      
      // Add to users list
      usersList.add(newUser.toMap());
      await prefs.setString(_usersKey, jsonEncode(usersList));
      
      _currentUser = newUser;
      _isLoggedIn = true;
      
      // Save current session
      await prefs.setBool(_isLoggedInKey, true);
      await prefs.setString(_currentUserKey, jsonEncode(_currentUser!.toMap()));
      
      notifyListeners();
      return true;
    } catch (e) {
      print('Create user error: $e');
      return false;
    }
  }

  // Save/Update user data
  Future<void> saveUserData(UserModel userModel) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final usersJson = prefs.getString(_usersKey) ?? '[]';
      final usersList = jsonDecode(usersJson) as List;
      
      // Find and update existing user
      final userIndex = usersList.indexWhere((user) => user['uid'] == userModel.uid);
      if (userIndex != -1) {
        usersList[userIndex] = userModel.toMap();
      } else {
        usersList.add(userModel.toMap());
      }
      
      // Save updated list
      await prefs.setString(_usersKey, jsonEncode(usersList));
      
      // Update current user if it's the same
      if (_currentUser?.uid == userModel.uid) {
        _currentUser = userModel;
        await prefs.setString(_currentUserKey, jsonEncode(_currentUser!.toMap()));
      }
      
      notifyListeners();
    } catch (e) {
      print('Save user data error: $e');
      rethrow;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_currentUserKey);
      await prefs.setBool(_isLoggedInKey, false);
      
      _currentUser = null;
      _isLoggedIn = false;
      notifyListeners();
    } catch (e) {
      print('Error signing out: $e');
    }
  }

  // Reset password
  Future<bool> resetPassword(String email, String newPassword) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final usersJson = prefs.getString(_usersKey) ?? '[]';
      final usersList = jsonDecode(usersJson) as List;
      
      // Find user and update password
      final userIndex = usersList.indexWhere((user) => user['email'] == email);
      if (userIndex != -1) {
        usersList[userIndex]['password'] = newPassword;
        await prefs.setString(_usersKey, jsonEncode(usersList));
        return true;
      } else {
        throw Exception('User not found');
      }
    } catch (e) {
      print('Reset password error: $e');
      return false;
    }
  }

  // Send password reset email (mock)
  Future<void> sendPasswordResetEmail(String email) async {
    await Future.delayed(const Duration(seconds: 1));
    print('Password reset email sent to: $email');
  }
}
