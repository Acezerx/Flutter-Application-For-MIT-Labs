import 'models/exam.dart';

final exams = [
  Exam(
      subject: 'Математика 1',
      dateTime: DateTime(2026, 12, 15, 9),
      rooms: ['АМФ ФИНКИ', '201']),
  Exam(
      subject: 'Структурно програмирање',
      dateTime: DateTime(2026, 12, 21, 12, 30),
      rooms: ['215', '216']),
  Exam(
      subject: 'Дискретна математика',
      dateTime: DateTime(2026, 12, 24, 10),
      rooms: ['АМФ ТМФ']),
  Exam(
      subject: 'Бази на податоци',
      dateTime: DateTime(2027, 1, 11, 8, 30),
      rooms: ['101', '102']),
  Exam(
      subject: 'Оперативни системи',
      dateTime: DateTime(2027, 1, 13, 14),
      rooms: ['200А']),
  Exam(
      subject: 'Компјутерски мрежи',
      dateTime: DateTime(2027, 1, 15, 11),
      rooms: ['201', '202']),
  Exam(
      subject: 'Веб програмирање',
      dateTime: DateTime(2027, 1, 18, 9),
      rooms: ['215']),
  Exam(
      subject: 'Алгоритми и податочни структури',
      dateTime: DateTime(2027, 1, 20, 13, 30),
      rooms: ['АМФ ФИНКИ']),
  Exam(
      subject: 'Софтверско инженерство',
      dateTime: DateTime(2027, 1, 22, 10),
      rooms: ['101', '103']),
  Exam(
      subject: 'Мобилни информациски системи',
      dateTime: DateTime(2027, 1, 25, 12),
      rooms: ['216']),
]..sort((a, b) => a.dateTime.compareTo(b.dateTime));
