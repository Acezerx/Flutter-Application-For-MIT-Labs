import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamInfo extends StatelessWidget {
  final Exam exam;

  const ExamInfo({super.key, required this.exam});

  String twoDigits(int number) => number.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final date = exam.dateTime;
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(exam.subject,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Row(children: [
            const Icon(Icons.calendar_today, size: 18),
            const SizedBox(width: 6),
            Text(
                '${twoDigits(date.day)}.${twoDigits(date.month)}.${date.year}'),
            const SizedBox(width: 8),
            const Icon(Icons.access_time, size: 18),
            const SizedBox(width: 6),
            Text('${twoDigits(date.hour)}:${twoDigits(date.minute)}'),
          ]),
          const SizedBox(height: 4),
          Row(children: [
            const Icon(Icons.meeting_room, size: 18),
            const SizedBox(width: 6),
            Expanded(child: Text(exam.rooms.join(', '))),
          ]),
        ],
      ),
    );
  }
}
