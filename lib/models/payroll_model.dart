class PayrollBreakdownItem {
  final int id;
  final String name;
  final double amount;
  final String? description;

  PayrollBreakdownItem({
    required this.id,
    required this.name,
    required this.amount,
    this.description,
  });

  factory PayrollBreakdownItem.fromJson(Map<String, dynamic> json) {
    return PayrollBreakdownItem(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      description: json['description'],
    );
  }
}

class PayrollModel {
  final int id;
  final int? headPayrollId;
  final int agreementId;
  final String? jobTitle;
  final String? periodLabel;
  final DateTime? periodStart;
  final DateTime? periodEnd;
  final DateTime? paymentDate;
  final double salaryMonth;
  final double legalBonus;
  final double agreementBonus;
  final double otherRevenues;
  final double overtimeHours;
  final double overtimeAmount;
  final double totalIncome;
  final double igss;
  final double isr;
  final double workingDays;
  final double baseSalary;
  final double totalDeduction;
  final double netSalary;
  final bool pay;
  final DateTime? createdAt;
  final List<PayrollBreakdownItem> deductions;
  final List<PayrollBreakdownItem> revenues;

  PayrollModel({
    required this.id,
    this.headPayrollId,
    required this.agreementId,
    this.jobTitle,
    this.periodLabel,
    this.periodStart,
    this.periodEnd,
    this.paymentDate,
    required this.salaryMonth,
    required this.legalBonus,
    required this.agreementBonus,
    required this.otherRevenues,
    required this.overtimeHours,
    required this.overtimeAmount,
    required this.totalIncome,
    required this.igss,
    required this.isr,
    required this.workingDays,
    required this.baseSalary,
    required this.totalDeduction,
    required this.netSalary,
    this.pay = false,
    this.createdAt,
    this.deductions = const [],
    this.revenues = const [],
  });

  factory PayrollModel.fromJson(Map<String, dynamic> json) {
    return PayrollModel(
      id: json['id'] ?? 0,
      headPayrollId: json['head_payroll_id'],
      agreementId: json['agreement_id'] ?? 0,
      jobTitle: json['job_title'],
      periodLabel: json['period_label'],
      periodStart: json['period_start'] != null
          ? DateTime.tryParse(json['period_start'])
          : null,
      periodEnd:
          json['period_end'] != null ? DateTime.tryParse(json['period_end']) : null,
      paymentDate: json['payment_date'] != null
          ? DateTime.tryParse(json['payment_date'])
          : null,
      salaryMonth: (json['salary_month'] ?? 0).toDouble(),
      legalBonus: (json['legal_bonus'] ?? 0).toDouble(),
      agreementBonus: (json['agreement_bonus'] ?? 0).toDouble(),
      otherRevenues: (json['other_revenues'] ?? 0).toDouble(),
      overtimeHours: (json['overtime_hours'] ?? 0).toDouble(),
      overtimeAmount: (json['overtime_amount'] ?? 0).toDouble(),
      totalIncome: (json['total_income'] ?? 0).toDouble(),
      igss: (json['igss'] ?? 0).toDouble(),
      isr: (json['isr'] ?? 0).toDouble(),
      workingDays: (json['working_days'] ?? 0).toDouble(),
      baseSalary: (json['base_salary'] ?? 0).toDouble(),
      totalDeduction: (json['total_deduction'] ?? 0).toDouble(),
      netSalary: (json['net_salary'] ?? 0).toDouble(),
      pay: json['pay'] == true || json['pay'] == 1,
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      deductions: (json['deductions'] as List? ?? [])
          .map((item) => PayrollBreakdownItem.fromJson(item))
          .toList(),
      revenues: (json['revenues'] as List? ?? [])
          .map((item) => PayrollBreakdownItem.fromJson(item))
          .toList(),
    );
  }
}
