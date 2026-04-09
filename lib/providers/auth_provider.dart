import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await ApiService.post(
        '/login',
        {
          'email': email,
          'password': password,
        },
        requiresAuth: false,
      );

      final data = response['data'];
      if (data != null && data['access_token'] != null) {
        await ApiService.saveToken(data['access_token']);
        _user = UserModel.fromJson(data['user'] ?? {});
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        throw Exception('Token no recibido');
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(Map<String, dynamic> userData) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await ApiService.post(
        '/register',
        userData,
        requiresAuth: false,
      );

      final data = response['data'];
      if (data != null && data['access_token'] != null) {
        await ApiService.saveToken(data['access_token']);
        _user = UserModel.fromJson(data['user'] ?? {});
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        throw Exception('Token no recibido');
      }
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    try {
      await ApiService.post('/logout', {});
    } catch (e) {
      // Ignorar errores al cerrar sesión
    } finally {
      await ApiService.deleteToken();
      _user = null;
      notifyListeners();
    }
  }

  Future<bool> checkAuthStatus() async {
    try {
      final token = await ApiService.getToken();
      if (token == null) return false;

      final response = await ApiService.get('/user-profile');
      _user = UserModel.fromJson(response['data'] ?? response);
      notifyListeners();
      return true;
    } catch (e) {
      await ApiService.deleteToken();
      _user = null;
      notifyListeners();
      return false;
    }
  }

  Future<void> updateProfile(Map<String, dynamic> data) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await ApiService.put('/employee/profile', data);
      final response = await ApiService.get('/user-profile');
      _user = UserModel.fromJson(response['data'] ?? response);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      rethrow;
    }
  }
}
