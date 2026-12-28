import 'package:flutter/material.dart';
import '../exams.dart';
import '../widgets/exam_info.dart';
import 'details_screen.dart';

class ExamsScreen extends StatelessWidget {
  const ExamsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Scaffold(
      appBar: AppBar(
        title: const FittedBox(child: Text('Распоред за испити - 212099')),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: exams.length,
        itemBuilder: (context, index) {
          final exam = exams[index];
          return Card(
            color: exam.dateTime.isAfter(now)
                ? Colors.green[100]
                : Colors.grey[300],
            child: InkWell(
              onTap: () {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailsScreen(exam: exam),
                    ));
              },
              child: ExamInfo(exam: exam),
            ),
          );
        },
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Center(
            heightFactor: 1,
            child: Badge(
              backgroundColor: Colors.blue[800],
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
              label: Text('Вкупно испити: ${exams.length}',
                  style: const TextStyle(fontSize: 16)),
            ),
          ),
        ),
      ),
    );
  }
}
