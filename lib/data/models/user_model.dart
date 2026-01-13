enum UserRole {
  superadmin,
  adminuser,
}

class UserModel {
  final String uid;
  final String name;
  final String email;
  final UserRole role;
  final String? branchId;

  UserModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.role,
    this.branchId,
  });

  factory UserModel.fromMap(Map<String, dynamic> data) {
    return UserModel(
      uid: data['uid'] ?? '',
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      role: data['role'] == 'superadmin' ? UserRole.superadmin : UserRole.adminuser,
      branchId: data['branchId'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'name': name,
      'email': email,
      'role': role.name,
      'branchId': branchId,
    };
  }
}

