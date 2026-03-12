import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/repositories/doctor_repository.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/entities/doctor_slot_entity.dart';
import '../models/user_model.dart';
import '../models/doctor_slot_model.dart';
import '../../core/constants/app_constants.dart';

class DoctorRepositoryImpl implements DoctorRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<List<UserEntity>> getApprovedDoctors() async {
    final snapshot = await _firestore.collection(AppConstants.usersCollection)
        .where('role', isEqualTo: AppConstants.roleDoctor)
        .where('approved', isEqualTo: true)
        .where('blocked', isEqualTo: false)
        .get();
    return snapshot.docs.map((doc) => UserModel.fromJson(doc.data(), doc.id)).toList();
  }

  @override
  Future<UserEntity?> getDoctorProfile(String doctorId) async {
    final doc = await _firestore.collection(AppConstants.usersCollection).doc(doctorId).get();
    if (doc.exists) {
      return UserModel.fromJson(doc.data()!, doc.id);
    }
    return null;
  }

  @override
  Future<void> addDoctorSlot(DoctorSlotEntity slot) async {
    final model = DoctorSlotModel(
      id: slot.id,
      doctorId: slot.doctorId,
      startTime: slot.startTime,
      endTime: slot.endTime,
      isBooked: slot.isBooked,
    );
    await _firestore.collection(AppConstants.doctorSlotsCollection).doc(slot.id).set(model.toJson());
  }

  @override
  Future<List<DoctorSlotEntity>> getDoctorSlots(String doctorId) async {
    final snapshot = await _firestore.collection(AppConstants.doctorSlotsCollection)
        .where('doctorId', isEqualTo: doctorId)
        .where('startTime', isGreaterThanOrEqualTo: Timestamp.now())
        .orderBy('startTime')
        .get();
    return snapshot.docs.map((doc) => DoctorSlotModel.fromJson(doc.data(), doc.id)).toList();
  }

  @override
  Future<void> removeDoctorSlot(String slotId) async {
    await _firestore.collection(AppConstants.doctorSlotsCollection).doc(slotId).delete();
  }

  @override
  Future<void> updateDoctorAvailability(String doctorId, bool isOnline) async {
    // Basic implementation; a specific doctor status table or user doc field could be used
    await _firestore.collection(AppConstants.usersCollection).doc(doctorId).update({
      'isOnline': isOnline,
    });
  }
}
