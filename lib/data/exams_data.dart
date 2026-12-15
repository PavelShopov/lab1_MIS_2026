import '../models/exam.dart';

final List<Exam> exams = [
  // Past exams
  Exam(
    subjectName: 'Математика 1',
    dateTime: DateTime(2026, 1, 10, 10, 0),
    rooms: ['АМФ 1', 'АМФ 2'],
  ),
  Exam(
    subjectName: 'Вовед во програмирање',
    dateTime: DateTime(2026, 1, 15, 12, 0),
    rooms: ['ЛАБ 1'],
  ),
  Exam(
    subjectName: 'Дискретна математика',
    dateTime: DateTime(2026, 2, 5, 9, 0),
    rooms: ['АМФ 3'],
  ),
  Exam(
    subjectName: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 2, 20, 11, 0),
    rooms: ['АМФ 1', 'ЛАБ 2'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2026, 11, 28, 10, 0),
    rooms: ['АМФ 2'],
  ),
  // Upcoming exams
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 12, 20, 10, 0),
    rooms: ['АМФ 1', 'АМФ 3'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи',
    dateTime: DateTime(2026, 12, 22, 12, 0),
    rooms: ['ЛАБ 3'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 1, 10, 9, 0),
    rooms: ['АМФ 2', 'АМФ 4'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 18, 11, 0),
    rooms: ['ЛАБ 1', 'ЛАБ 2'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2027, 2, 3, 10, 0),
    rooms: ['АМФ 1'],
  ),
];
