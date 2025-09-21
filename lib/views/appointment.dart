import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../viewmodels/appointment_viewmodel.dart';
import '../../models/appointment_model.dart';

class AppointmentListScreen extends ConsumerStatefulWidget {
  const AppointmentListScreen({super.key});

  @override
  ConsumerState<AppointmentListScreen> createState() =>
      _AppointmentListScreenState();
}

class _AppointmentListScreenState
    extends ConsumerState<AppointmentListScreen> {
  DateTime? _selectedDate;

  @override
  Widget build(BuildContext context) {
    final appointments = ref.watch(appointmentProvider);

    return Column(
      children: [
        // horizontal 14-day selector
        SizedBox(
          height: 88,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            itemCount: 14,
            itemBuilder: (context, index) {
              final day = DateTime.now().add(Duration(days: index));
              final selected = _selectedDate != null &&
                  _selectedDate!.year == day.year &&
                  _selectedDate!.month == day.month &&
                  _selectedDate!.day == day.day;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: ChoiceChip(
                  selected: selected,
                  label: Text('${day.day}/${day.month}'),
                  onSelected: (v) {
                    setState(() {
                      _selectedDate = day;
                    });
                  },
                ),
              );
            },
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: appointments.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, i) {
              final a = appointments[i];
              return ListTile(
                title: Text(a.title),
                subtitle: Text(
                    '${a.availableDates.length} available date(s)\n${a.timeSlot}'),
                trailing: ElevatedButton(
                  child: const Text('Book'),
                  onPressed: () {
                    _onBook(a);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  void _onBook(Appointment appointment) async {
    final date = _selectedDate ?? appointment.availableDates.first;
    // TODO: replace with real uid from auth
    const currentUid = 'test_user';
    await ref
        .read(appointmentProvider.notifier)
        .book(appointment.id, date, currentUid);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            'Booked ${appointment.title} on ${date.toLocal().toIso8601String().split("T").first}'),
      ),
    );
  }
}
