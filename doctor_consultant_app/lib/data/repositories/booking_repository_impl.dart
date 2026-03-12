import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/repositories/booking_repository.dart';
import '../../domain/entities/booking_entity.dart';
import '../models/booking_model.dart';
import '../../core/constants/app_constants.dart';

class BookingRepositoryImpl implements BookingRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  @override
  Future<BookingEntity> createBooking(BookingEntity booking) async {
    final model = BookingModel(
      id: booking.id,
      doctorId: booking.doctorId,
      userId: booking.userId,
      startTime: booking.startTime,
      endTime: booking.endTime,
      duration: booking.duration,
      totalAmount: booking.totalAmount,
      commission: booking.commission,
      doctorEarning: booking.doctorEarning,
      status: booking.status,
      createdAt: booking.createdAt,
    );
    await _firestore.collection(AppConstants.bookingsCollection).doc(booking.id).set(model.toJson());
    return booking;
  }

  @override
  Future<List<BookingEntity>> getUserBookings(String userId) async {
    final snapshot = await _firestore.collection(AppConstants.bookingsCollection)
        .where('userId', isEqualTo: userId)
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => BookingModel.fromJson(doc.data(), doc.id)).toList();
  }

  @override
  Future<List<BookingEntity>> getDoctorBookings(String doctorId) async {
    final snapshot = await _firestore.collection(AppConstants.bookingsCollection)
        .where('doctorId', isEqualTo: doctorId)
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => BookingModel.fromJson(doc.data(), doc.id)).toList();
  }

  @override
  Future<void> updateBookingStatus(String bookingId, String status) async {
    await _firestore.collection(AppConstants.bookingsCollection).doc(bookingId).update({
      'status': status,
    });
  }

  @override
  Future<List<BookingEntity>> getAllBookings() async {
    final snapshot = await _firestore.collection(AppConstants.bookingsCollection)
        .orderBy('createdAt', descending: true)
        .get();
    return snapshot.docs.map((doc) => BookingModel.fromJson(doc.data(), doc.id)).toList();
  }
}
