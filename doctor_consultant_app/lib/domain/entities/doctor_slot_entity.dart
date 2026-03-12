// doctor_slot_entity.dart
class DoctorSlotEntity {
  final String id;
  final String doctorId;
  final DateTime startTime;
  final DateTime endTime;
  final bool isBooked;

  DoctorSlotEntity({
    required this.id,
    required this.doctorId,
    required this.startTime,
    required this.endTime,
    required this.isBooked,
  });
}
