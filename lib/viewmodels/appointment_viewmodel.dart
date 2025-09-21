import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../models/appointment_model.dart';
import '../repositories/appointment_repo.dart';

final appointmentProvider =
StateNotifierProvider<AppointmentViewModel, List<Appointment>>(
      (ref) => AppointmentViewModel(),
);

class AppointmentViewModel extends StateNotifier<List<Appointment>> {
  final AppointmentRepository _repo = AppointmentRepository();
  StreamSubscription<List<Appointment>>? _subscription;

  AppointmentViewModel() : super([]) {
    _loadAppointments();
  }

  void _loadAppointments() {
    _subscription = _repo.getAppointments().listen((appointments) {
      state = appointments;
    });
  }

  Future<void> book(String appointmentId, DateTime date, String uid) async {
    await _repo.bookAppointment(
      appointmentId: appointmentId,
      date: date,
      userId: uid,
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
