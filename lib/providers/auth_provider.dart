import 'package:flutter/material.dart';
import '../models/user.dart';

/// Lightweight mock authentication. There is no backend in this build,
/// but the flow (validation, loading state, error state, session state)
/// mirrors what a real integration would need.
class AuthProvider extends ChangeNotifier {
  AppUser? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;
  bool _hasSeenOnboarding = false;

  AppUser? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get hasSeenOnboarding => _hasSeenOnboarding;

  void completeOnboarding() {
    _hasSeenOnboarding = true;
    notifyListeners();
  }

  Future<bool> login({required String email, required String password}) async {
    _setLoading(true);
    _errorMessage = null;
    await Future.delayed(const Duration(milliseconds: 600));

    if (email.trim().isEmpty || !email.contains('@')) {
      _errorMessage = 'Please enter a valid email address.';
      _setLoading(false);
      return false;
    }
    if (password.length < 6) {
      _errorMessage = 'Password must be at least 6 characters.';
      _setLoading(false);
      return false;
    }

    _currentUser = AppUser(
      fullName: email.split('@').first,
      email: email.trim(),
    );
    _setLoading(false);
    return true;
  }

  Future<bool> signUp({
    required String fullName,
    required String email,
    required String phone,
    required String password,
    required String confirmPassword,
  }) async {
    _setLoading(true);
    _errorMessage = null;
    await Future.delayed(const Duration(milliseconds: 600));

    if (fullName.trim().isEmpty) {
      _errorMessage = 'Please enter your full name.';
      _setLoading(false);
      return false;
    }
    if (!email.contains('@')) {
      _errorMessage = 'Please enter a valid email address.';
      _setLoading(false);
      return false;
    }
    if (password.length < 6) {
      _errorMessage = 'Password must be at least 6 characters.';
      _setLoading(false);
      return false;
    }
    if (password != confirmPassword) {
      _errorMessage = 'Passwords do not match.';
      _setLoading(false);
      return false;
    }

    _currentUser = AppUser(fullName: fullName.trim(), email: email.trim(), phone: phone.trim());
    _setLoading(false);
    return true;
  }

  void updateProfile({String? fullName, String? phone}) {
    if (_currentUser == null) return;
    _currentUser = _currentUser!.copyWith(fullName: fullName, phone: phone);
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
