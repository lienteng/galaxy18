class CheckInOutTime {
  final int scheduleId;
  final int empId;
  final int companyShiftId;
  final String scheduleDate;
  final String stTime;
  final String frTime;
  final String toTime;
  final String locationName;
  final String shiftName;
  final String checkType;

  CheckInOutTime({
    required this.scheduleId,
    required this.empId,
    required this.companyShiftId,
    required this.scheduleDate,
    required this.stTime,
    required this.frTime,
    required this.toTime,
    required this.locationName,
    required this.shiftName,
    required this.checkType,
  });

  factory CheckInOutTime.fromJson(Map<String, dynamic> json) {
    return CheckInOutTime(
      scheduleId: json['schedule_id'] ?? 0,
      empId: json['emp_id'] ?? 0,
      companyShiftId: json['company_shift_id'] ?? 0,
      scheduleDate: json['schedule_date'] ?? '',
      stTime: json['st_time'] ?? '',
      frTime: json['fr_time'] ?? '',
      toTime: json['to_time'] ?? '',
      locationName: json['location_name'] ?? '',
      shiftName: json['shift_name'] ?? '',
      checkType: json['check_type'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'schedule_id': scheduleId,
      'emp_id': empId,
      'company_shift_id': companyShiftId,
      'schedule_date': scheduleDate,
      'st_time': stTime,
      'fr_time': frTime,
      'to_time': toTime,
      'location_name': locationName,
      'shift_name': shiftName,
      'check_type': checkType,
    };
  }
}

class GetTimeResponse {
  final int scheduleId;
  final int empId;
  final String date;
  final String stTime;
  final String frTime;
  final String toTime;
  final String checkType;
  final String shiftName;

  GetTimeResponse({
    required this.scheduleId,
    required this.empId,
    required this.date,
    required this.stTime,
    required this.frTime,
    required this.toTime,
    required this.checkType,
    required this.shiftName,
  });

  factory GetTimeResponse.fromJson(Map<String, dynamic> json) {
    return GetTimeResponse(
      scheduleId: json['schedule_id'] ?? 0,
      empId: json['emp_id'] ?? 0,
      date: json['date'] ?? '',
      stTime: json['st_time'] ?? '',
      frTime: json['fr_time'] ?? '',
      toTime: json['to_time'] ?? '',
      checkType: json['check_type'] ?? '',
      shiftName: json['shift_name'] ?? '',
    );
  }
}
