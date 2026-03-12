import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/doctor_slot_entity.dart';

class DoctorSlotModel extends DoctorSlotEntity {
  DoctorSlotModel({
    required super.id,
    required super.doctorId,
    required super.startTime,
    required super.endTime,
    required super.isBooked,
  });

  factory DoctorSlotModel.fromJson(Map<String, dynamic> json, String id) {
    return DoctorSlotModel(
      id: id,
      doctorId: json['doctorId'] ?? '',
      startTime: (json['startTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endTime: (json['endTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isBooked: json['isBooked'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'doctorId': doctorId,
      'startTime': Timestamp.fromDate(startTime),
      'endTime': Timestamp.fromDate(endTime),
      'isBooked': isBooked,
    };
  }
}
