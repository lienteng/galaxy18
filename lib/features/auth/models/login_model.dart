class LoginResponse {
  final int id;
  final String userName;
  final String password;
  final String? avatar;
  final int empId;
  final int? roleId;
  final String createdAt;
  final String updatedAt;
  final String? deviceId;
  final String? deviceToken;
  final String? fcmToken;
  final String status;
  final String? confirmOtp;
  final Employee? employee;
  final List<UserRole> userRoles;
  final List<dynamic> userPermissions;
  final List<dynamic> webMenu;

  LoginResponse({
    required this.id,
    required this.userName,
    required this.password,
    this.avatar,
    required this.empId,
    this.roleId,
    required this.createdAt,
    required this.updatedAt,
    this.deviceId,
    this.deviceToken,
    this.fcmToken,
    required this.status,
    this.confirmOtp,
    this.employee,
    required this.userRoles,
    required this.userPermissions,
    required this.webMenu,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      id: json['id'] ?? 0,
      userName: json['user_name'] ?? '',
      password: json['password'] ?? '',
      avatar: json['avatar'],
      empId: json['emp_id'] ?? 0,
      roleId: json['role_id'],
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      deviceId: json['device_id'],
      deviceToken: json['device_token'],
      fcmToken: json['fcm_token'],
      status: json['status'] ?? '',
      confirmOtp: json['confirm_otp'],
      employee: json['Employee'] != null 
          ? Employee.fromJson(json['Employee']) 
          : null,
      userRoles: (json['UserRoles'] as List?)
          ?.map((e) => UserRole.fromJson(e))
          .toList() ?? [],
      userPermissions: json['UserPermissions'] ?? [],
      webMenu: json['web_menu'] ?? [],
    );
  }
}

class Employee {
  final int id;
  final String name;
  final String empNo;
  final String mobilePhone;
  final String email;
  final String duties;
  final Position? position;
  final Province? province;
  final District? district;
  final Gender? gender;

  Employee({
    required this.id,
    required this.name,
    required this.empNo,
    required this.mobilePhone,
    required this.email,
    required this.duties,
    this.position,
    this.province,
    this.district,
    this.gender,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      empNo: json['emp_no'] ?? '',
      mobilePhone: json['mobile_phone'] ?? '',
      email: json['email'] ?? '',
      duties: json['duties'] ?? '',
      position: json['Position'] != null 
          ? Position.fromJson(json['Position']) 
          : null,
      province: json['Province'] != null 
          ? Province.fromJson(json['Province']) 
          : null,
      district: json['District'] != null 
          ? District.fromJson(json['District']) 
          : null,
      gender: json['Gender'] != null 
          ? Gender.fromJson(json['Gender']) 
          : null,
    );
  }
}

class Position {
  final String nameLo;
  final String nameEn;

  Position({required this.nameLo, required this.nameEn});

  factory Position.fromJson(Map<String, dynamic> json) {
    return Position(
      nameLo: json['name_lo'] ?? '',
      nameEn: json['name_en'] ?? '',
    );
  }
}

class Province {
  final String nameLo;
  final String nameEn;

  Province({required this.nameLo, required this.nameEn});

  factory Province.fromJson(Map<String, dynamic> json) {
    return Province(
      nameLo: json['name_lo'] ?? '',
      nameEn: json['name_en'] ?? '',
    );
  }
}

class District {
  final String nameLo;
  final String nameEn;

  District({required this.nameLo, required this.nameEn});

  factory District.fromJson(Map<String, dynamic> json) {
    return District(
      nameLo: json['name_lo'] ?? '',
      nameEn: json['name_en'] ?? '',
    );
  }
}

class Gender {
  final String nameLo;
  final String nameEn;

  Gender({required this.nameLo, required this.nameEn});

  factory Gender.fromJson(Map<String, dynamic> json) {
    return Gender(
      nameLo: json['name_lo'] ?? '',
      nameEn: json['name_en'] ?? '',
    );
  }
}

class UserRole {
  final int id;
  final int roleId;
  final int userId;
  final String createdAt;
  final String updatedAt;
  final Role? role;

  UserRole({
    required this.id,
    required this.roleId,
    required this.userId,
    required this.createdAt,
    required this.updatedAt,
    this.role,
  });

  factory UserRole.fromJson(Map<String, dynamic> json) {
    return UserRole(
      id: json['id'] ?? 0,
      roleId: json['role_id'] ?? 0,
      userId: json['user_id'] ?? 0,
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      role: json['Role'] != null ? Role.fromJson(json['Role']) : null,
    );
  }
}

class Role {
  final String name;
  final String? description;
  final int status;

  Role({
    required this.name,
    this.description,
    required this.status,
  });

  factory Role.fromJson(Map<String, dynamic> json) {
    return Role(
      name: json['name'] ?? '',
      description: json['description'],
      status: json['status'] ?? 0,
    );
  }
}

class LoginTokenResponse {
  final String token;
  final String expiresIn;
  final String refreshToken;

  LoginTokenResponse({
    required this.token,
    required this.expiresIn,
    required this.refreshToken,
  });

  factory LoginTokenResponse.fromJson(Map<String, dynamic> json) {
    return LoginTokenResponse(
      token: json['token'] ?? '',
      expiresIn: json['expiresIn'] ?? '',
      refreshToken: json['refreshToken'] ?? '',
    );
  }
}
