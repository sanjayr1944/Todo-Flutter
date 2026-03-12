import 'package:flutter/material.dart';
import 'package:get/get.dart';

class BookAppointmentPage extends StatelessWidget {
  const BookAppointmentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Book Appointment')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Get.back(),
          child: const Text('Confirm Booking'),
        ),
      ),
    );
  }
}

class DoctorProfilePage extends StatelessWidget {
  const DoctorProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Doctor Profile')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => Get.toNamed('/book-appointment'),
          child: const Text('Book Now'),
        ),
      ),
    );
  }
}
