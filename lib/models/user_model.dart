class UserModel {
  final int id;
  final String name;
  final String? lastname;
  final String? fullName;
  final String email;
  final String? phone;
  final int? roleId;
  final String? roleName;
  final int? selectedCompanyId;
  final String? companyName;
  final bool isEmployee;
  final String? avatar;

  UserModel({
    required this.id,
    required this.name,
    this.lastname,
    this.fullName,
    required this.email,
    this.phone,
    this.roleId,
    this.roleName,
    this.selectedCompanyId,
    this.companyName,
    this.isEmployee = false,
    this.avatar,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      lastname: json['lastname'],
      fullName: json['full_name'],
      email: json['email'] ?? '',
      phone: json['phone'],
      roleId: json['role_id'],
      roleName: json['role_name'],
      selectedCompanyId: json['selected_company_id'],
      companyName: json['company_name'],
      isEmployee: json['is_employee'] == true || json['isEmployee'] == 1,
      avatar: json['avatar'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'lastname': lastname,
      'full_name': fullName,
      'email': email,
      'phone': phone,
      'role_id': roleId,
      'role_name': roleName,
      'selected_company_id': selectedCompanyId,
      'company_name': companyName,
      'is_employee': isEmployee,
      'avatar': avatar,
    };
  }
}
