import '../entities/user_entity.dart';
import '../entities/doctor_slot_entity.dart';

abstract class DoctorRepository {
  Future<List<UserEntity>> getApprovedDoctors();
  Future<UserEntity?> getDoctorProfile(String doctorId);
  Future<void> addDoctorSlot(DoctorSlotEntity slot);
  Future<List<DoctorSlotEntity>> getDoctorSlots(String doctorId);
  Future<void> removeDoctorSlot(String slotId);
  Future<void> updateDoctorAvailability(String doctorId, bool isOnline);
}
