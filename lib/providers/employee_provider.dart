import 'package:flutter/material.dart';
import '../models/employee_model.dart';
import '../services/api_service.dart';

class EmployeeProvider with ChangeNotifier {
  List<EmployeeModel> _employees = [];
  EmployeeModel? _currentEmployee;
  bool _isLoading = false;
  String? _errorMessage;

  List<EmployeeModel> get employees => _employees;
  EmployeeModel? get currentEmployee => _currentEmployee;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchEmployees() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await ApiService.get('/employee/profile');
      final employee = EmployeeModel.fromJson(response['data'] ?? response);
      _employees = [employee];
      _currentEmployee = employee;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchEmployeeById(int id) async {
    await fetchEmployees();
  }

  Future<bool> updateEmployee(int id, Map<String, dynamic> data) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await ApiService.put('/employee/profile', data);
      await fetchEmployees();
      return true;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearEmployees() {
    _employees = [];
    _currentEmployee = null;
    notifyListeners();
  }
}
