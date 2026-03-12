class AppConstants {
  // Firestore Collections
  static const String usersCollection = 'users';
  static const String doctorsCollection = 'doctors';
  static const String bookingsCollection = 'bookings';
  static const String doctorSlotsCollection = 'doctor_slots';
  static const String chatsCollection = 'chats';
  static const String messagesCollection = 'messages';
  static const String transactionsCollection = 'transactions';
  static const String notificationsCollection = 'notifications';

  // Booking Statuses
  static const String statusPending = 'pending';
  static const String statusAccepted = 'accepted';
  static const String statusRejected = 'rejected';
  static const String statusCompleted = 'completed';

  // Role Names
  static const String rolePatient = 'patient';
  static const String roleDoctor = 'doctor';
  static const String roleAdmin = 'admin';
}
