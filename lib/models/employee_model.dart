class EmployeeModel {
  final int id;
  final int userId;
  final String? address;
  final String? bank;
  final String? bankAccount;
  final String? phone;
  final String? emergencyContactName;
  final String? emergencyContactPhone;
  final String userName;
  final String userEmail;
  final String? companyName;
  final String? departmentName;
  final String? jobTitle;

  EmployeeModel({
    required this.id,
    required this.userId,
    this.address,
    this.bank,
    this.bankAccount,
    this.phone,
    this.emergencyContactName,
    this.emergencyContactPhone,
    required this.userName,
    required this.userEmail,
    this.companyName,
    this.departmentName,
    this.jobTitle,
  });

  factory EmployeeModel.fromJson(Map<String, dynamic> json) {
    final user = json['user'] as Map<String, dynamic>? ?? {};
    final employee = json['employee'] as Map<String, dynamic>? ?? {};

    return EmployeeModel(
      id: employee['id'] ?? 0,
      userId: user['id'] ?? 0,
      address: employee['address'],
      bank: employee['bank'],
      bankAccount: employee['bank_account'],
      phone: user['phone'],
      emergencyContactName: employee['emergency_contact_name'],
      emergencyContactPhone: employee['emergency_contact_phone'],
      userName: user['full_name'] ?? user['name'] ?? '',
      userEmail: user['email'] ?? '',
      companyName: employee['company'],
      departmentName: employee['departament'],
      jobTitle: employee['job_title'],
    );
  }
}
