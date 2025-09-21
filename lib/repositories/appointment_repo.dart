import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/appointment_model.dart';

class AppointmentRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Appointment>> getAppointments() {
    return _firestore.collection('appointments').snapshots().map(
            (snapshot) => snapshot.docs
            .map((doc) => Appointment.fromFirestore(doc))
            .toList());
  }

  Future<void> bookAppointment({
    required String appointmentId,
    required DateTime date,
    required String userId,
  }) async {
    await _firestore
        .collection('appointments')
        .doc(appointmentId)
        .collection('bookings')
        .doc(userId)
        .set({
      'date': Timestamp.fromDate(date),
      'userId': userId,
      'bookedAt': Timestamp.now(),
    });
  }
}
