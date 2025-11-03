import 'package:flutter/material.dart';

import '../models/user_model.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  String? _error;
  String? get error => _error;

  // Mock sign in method
  Future<void> signInWithEmailAndPassword(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    // For testing, allow any email/password
    _user = UserModel(
      id: '1',
      name: 'Test User',
      email: email,
      phone: null,
      address: null,
      profileImageUrl: null,
    );

    _isLoading = false;
    notifyListeners();
  }

  // Mock sign up method
  Future<void> signUpWithEmailAndPassword(
    String email,
    String password,
    String name,
  ) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    _user = UserModel(
      id: '1',
      name: name,
      email: email,
      phone: null,
      address: null,
      profileImageUrl: null,
    );

    _isLoading = false;
    notifyListeners();
  }

  // Mock sign out method
  Future<void> signOut() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    _user = null;
    _isLoading = false;
    notifyListeners();
  }

  // Mock update profile method
  Future<void> updateProfile({
    String? name,
    String? email,
    String? phone,
  }) async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    if (_user != null) {
      _user = UserModel(
        id: _user!.id,
        name: name ?? _user!.name,
        email: email ?? _user!.email,
        phone: phone ?? _user!.phone,
        address: _user!.address,
        profileImageUrl: _user!.profileImageUrl,
      );
    }

    _isLoading = false;
    notifyListeners();
  }

  // Mock reset password method
  Future<void> resetPassword(String email) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 1)); // Simulate network delay

    _isLoading = false;
    notifyListeners();
  }
}
