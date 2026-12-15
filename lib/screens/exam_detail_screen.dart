import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({super.key, required this.exam});

  String _timeRemaining() {
    final now = DateTime.now();
    if (exam.dateTime.isBefore(now)) return 'Испитот е завршен';
    final diff = exam.dateTime.difference(now);
    return '${diff.inDays} дена, ${diff.inHours % 24} часа';
  }

  @override
  Widget build(BuildContext context) {
    final date =
        '${exam.dateTime.day.toString().padLeft(2, '0')}.${exam.dateTime.month.toString().padLeft(2, '0')}.${exam.dateTime.year}';
    final time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(title: Text(exam.subjectName)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exam.subjectName,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            Row(children: [
              const Icon(Icons.calendar_today, size: 16),
              const SizedBox(width: 8),
              Text(date),
              const SizedBox(width: 16),
              const Icon(Icons.access_time, size: 16),
              const SizedBox(width: 8),
              Text(time),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              const Icon(Icons.meeting_room, size: 16),
              const SizedBox(width: 8),
              Text(exam.rooms.join(', ')),
            ]),
            const SizedBox(height: 20),
            const Divider(),
            const SizedBox(height: 10),
            Text(_timeRemaining(),
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
