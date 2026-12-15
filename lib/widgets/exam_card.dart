import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.dateTime.isBefore(DateTime.now());

    final date =
        '${exam.dateTime.day.toString().padLeft(2, '0')}.${exam.dateTime.month.toString().padLeft(2, '0')}.${exam.dateTime.year}';
    final time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      shape: const RoundedRectangleBorder(),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                exam.subjectName,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: isPast ? Colors.grey : Colors.black,
                ),
              ),
              const SizedBox(height: 6),
              Row(children: [
                const Icon(Icons.calendar_today, size: 14),
                const SizedBox(width: 4),
                Text(date, style: TextStyle(color: isPast ? Colors.grey : Colors.black)),
                const SizedBox(width: 12),
                const Icon(Icons.access_time, size: 14),
                const SizedBox(width: 4),
                Text(time, style: TextStyle(color: isPast ? Colors.grey : Colors.black)),
              ]),
              const SizedBox(height: 4),
              Row(children: [
                const Icon(Icons.meeting_room, size: 14),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    exam.rooms.join(', '),
                    style: TextStyle(color: isPast ? Colors.grey : Colors.black),
                  ),
                ),
              ]),
            ],
          ),
        ),
      ),
    );
  }
}
