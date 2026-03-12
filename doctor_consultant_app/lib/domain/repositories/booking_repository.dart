import '../entities/booking_entity.dart';

abstract class BookingRepository {
  Future<BookingEntity> createBooking(BookingEntity booking);
  Future<List<BookingEntity>> getUserBookings(String userId);
  Future<List<BookingEntity>> getDoctorBookings(String doctorId);
  Future<void> updateBookingStatus(String bookingId, String status);
  Future<List<BookingEntity>> getAllBookings(); // admin
}
