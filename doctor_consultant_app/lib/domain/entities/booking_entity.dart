// booking_entity.dart
class BookingEntity {
  final String id;
  final String doctorId;
  final String userId;
  final DateTime startTime;
  final DateTime endTime;
  final int duration;
  final double totalAmount;
  final double commission;
  final double doctorEarning;
  final String status; // pending | accepted | rejected | completed
  final DateTime createdAt;

  BookingEntity({
    required this.id,
    required this.doctorId,
    required this.userId,
    required this.startTime,
    required this.endTime,
    required this.duration,
    required this.totalAmount,
    required this.commission,
    required this.doctorEarning,
    required this.status,
    required this.createdAt,
  });
}
