// user_entity.dart
class UserEntity {
  final String id;
  final String name;
  final String email;
  final String role; // patient | doctor | admin
  final bool approved;
  final bool blocked;
  final DateTime createdAt;
  final String? fcmToken;

  UserEntity({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.approved,
    required this.blocked,
    required this.createdAt,
    this.fcmToken,
  });

  bool get isDoctor => role == 'doctor';
  bool get isPatient => role == 'patient';
  bool get isAdmin => role == 'admin';
}
