import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_info.dart';

class DetailsScreen extends StatelessWidget {
  final Exam exam;

  const DetailsScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final remaining = exam.dateTime.difference(DateTime.now());
    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испитот')),
      body: ListView(
        children: [
          ExamInfo(exam: exam),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              remaining.isNegative
                  ? 'Испитот помина.'
                  : 'Преостануваат: ${remaining.inDays} дена, ${remaining.inHours % 24} часа',
              style: const TextStyle(fontSize: 18),
            ),
          ),
        ],
      ),
    );
  }
}
