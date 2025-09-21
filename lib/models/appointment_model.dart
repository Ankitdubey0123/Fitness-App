import 'package:cloud_firestore/cloud_firestore.dart';

class Appointment {
  final String id;
  final String title;
  final String description;
  final List<DateTime> availableDates; // multiple dates
  final String timeSlot;

  Appointment({
    required this.id,
    required this.title,
    required this.description,
    required this.availableDates,
    required this.timeSlot,
  });

  factory Appointment.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    final timestamps = (data['availableDates'] as List<dynamic>? ?? []);
    return Appointment(
      id: doc.id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      availableDates: timestamps
          .map((t) => (t as Timestamp).toDate())
          .toList(),
      timeSlot: data['timeSlot'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'availableDates': availableDates.map((d) => Timestamp.fromDate(d)).toList(),
      'timeSlot': timeSlot,
    };
  }
}
