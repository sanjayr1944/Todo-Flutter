import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/booking_entity.dart';

class BookingModel extends BookingEntity {
  BookingModel({
    required super.id,
    required super.doctorId,
    required super.userId,
    required super.startTime,
    required super.endTime,
    required super.duration,
    required super.totalAmount,
    required super.commission,
    required super.doctorEarning,
    required super.status,
    required super.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json, String id) {
    return BookingModel(
      id: id,
      doctorId: json['doctorId'] ?? '',
      userId: json['userId'] ?? '',
      startTime: (json['startTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      endTime: (json['endTime'] as Timestamp?)?.toDate() ?? DateTime.now(),
      duration: json['duration'] ?? 0,
      totalAmount: (json['totalAmount'] ?? 0).toDouble(),
      commission: (json['commission'] ?? 0).toDouble(),
      doctorEarning: (json['doctorEarning'] ?? 0).toDouble(),
      status: json['status'] ?? 'pending',
      createdAt: (json['createdAt'] as Timestamp?)?.toDate() ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'doctorId': doctorId,
      'userId': userId,
      'startTime': Timestamp.fromDate(startTime),
      'endTime': Timestamp.fromDate(endTime),
      'duration': duration,
      'totalAmount': totalAmount,
      'commission': commission,
      'doctorEarning': doctorEarning,
      'status': status,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }
}
