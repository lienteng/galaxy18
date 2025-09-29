class CameLateResponse {
  final int id;
  final int scheduleDetailId;
  final String description;
  final String fileName;
  final String fileType;
  final int fileSize;
  final String date;
  final String status;
  final String createdAt;
  final String updatedAt;
  final String? deletedAt;
  final ScheduleDetail? scheduleDetail;

  CameLateResponse({
    required this.id,
    required this.scheduleDetailId,
    required this.description,
    required this.fileName,
    required this.fileType,
    required this.fileSize,
    required this.date,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    this.scheduleDetail,
  });

  factory CameLateResponse.fromJson(Map<String, dynamic> json) {
    return CameLateResponse(
      id: json['id'] ?? 0,
      scheduleDetailId: json['schedule_detail_id'] ?? 0,
      description: json['description'] ?? '',
      fileName: json['file_name'] ?? '',
      fileType: json['file_type'] ?? '',
      fileSize: json['file_size'] ?? 0,
      date: json['date'] ?? '',
      status: json['status'] ?? '',
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      deletedAt: json['deletedAt'],
      scheduleDetail: json['ScheduleDetail'] != null
          ? ScheduleDetail.fromJson(json['ScheduleDetail'])
          : null,
    );
  }
}

class ScheduleDetail {
  final int id;
  final int empId;
  final int companyShiftId;
  final String date;
  final String stTime;
  final String frTime;
  final String toTime;
  final int status;
  final String createdAt;
  final String updatedAt;
  final Employee? employee;

  ScheduleDetail({
    required this.id,
    required this.empId,
    required this.companyShiftId,
    required this.date,
    required this.stTime,
    required this.frTime,
    required this.toTime,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    this.employee,
  });

  factory ScheduleDetail.fromJson(Map<String, dynamic> json) {
    return ScheduleDetail(
      id: json['id'] ?? 0,
      empId: json['emp_id'] ?? 0,
      companyShiftId: json['company_shift_id'] ?? 0,
      date: json['date'] ?? '',
      stTime: json['st_time'] ?? '',
      frTime: json['fr_time'] ?? '',
      toTime: json['to_time'] ?? '',
      status: json['status'] ?? 0,
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      employee: json['Employee'] != null
          ? Employee.fromJson(json['Employee'])
          : null,
    );
  }
}

class Employee {
  final int id;
  final int companyId;
  final int? departmentId;
  final int branchId;
  final String empNo;
  final int provinceId;
  final int districtId;
  final String village;
  final String name;
  final String lastName;
  final int genderId;
  final String birthday;
  final int status;
  final int nationalId;
  final int ethnicityId;
  final String avatar;
  final String email;
  final String mobilePhone;
  final String telephone;
  final String duties;
  final int positionId;
  final String documentPath;
  final String signAt;
  final String? resignAt;
  final String createdAt;
  final String updatedAt;

  Employee({
    required this.id,
    required this.companyId,
    this.departmentId,
    required this.branchId,
    required this.empNo,
    required this.provinceId,
    required this.districtId,
    required this.village,
    required this.name,
    required this.lastName,
    required this.genderId,
    required this.birthday,
    required this.status,
    required this.nationalId,
    required this.ethnicityId,
    required this.avatar,
    required this.email,
    required this.mobilePhone,
    required this.telephone,
    required this.duties,
    required this.positionId,
    required this.documentPath,
    required this.signAt,
    this.resignAt,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'] ?? 0,
      companyId: json['company_id'] ?? 0,
      departmentId: json['department_id'],
      branchId: json['branch_id'] ?? 0,
      empNo: json['emp_no'] ?? '',
      provinceId: json['province_id'] ?? 0,
      districtId: json['district_id'] ?? 0,
      village: json['village'] ?? '',
      name: json['name'] ?? '',
      lastName: json['last_name'] ?? '',
      genderId: json['gender_id'] ?? 0,
      birthday: json['birthday'] ?? '',
      status: json['status'] ?? 0,
      nationalId: json['national_id'] ?? 0,
      ethnicityId: json['ethnicity_id'] ?? 0,
      avatar: json['avatar'] ?? '',
      email: json['email'] ?? '',
      mobilePhone: json['mobile_phone'] ?? '',
      telephone: json['telephone'] ?? '',
      duties: json['duties'] ?? '',
      positionId: json['position_id'] ?? 0,
      documentPath: json['document_path'] ?? '',
      signAt: json['signAt'] ?? '',
      resignAt: json['resignAt'],
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
    );
  }
}
