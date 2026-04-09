import 'package:flutter/material.dart';
import '../models/payroll_model.dart';
import '../services/api_service.dart';

class PayrollProvider with ChangeNotifier {
  List<PayrollModel> _payrolls = [];
  PayrollModel? _currentPayroll;
  bool _isLoading = false;
  String? _errorMessage;

  List<PayrollModel> get payrolls => _payrolls;
  PayrollModel? get currentPayroll => _currentPayroll;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchUserPayrolls() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await ApiService.get('/employee/payrolls');

      if (response['data'] is List) {
        _payrolls = (response['data'] as List)
            .map((json) => PayrollModel.fromJson(json))
            .toList();
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchPayrollById(int id) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final response = await ApiService.get('/employee/payroll/$id');
      _currentPayroll = PayrollModel.fromJson(response['data'] ?? response);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchPayrollsByPeriod(int month, int year) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await fetchUserPayrolls();
      _payrolls = _payrolls.where((payroll) {
        final date = payroll.paymentDate ?? payroll.createdAt;
        return date != null && date.month == month && date.year == year;
      }).toList();

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearPayrolls() {
    _payrolls = [];
    _currentPayroll = null;
    notifyListeners();
  }
}
