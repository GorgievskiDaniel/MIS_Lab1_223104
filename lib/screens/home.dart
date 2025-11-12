import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/Exam.dart';
import '../widgets/ExamList.dart';



class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  final List<Exam> exams = [
    Exam(
      subjectName: 'Објектно ориентирано програмирање',
      dateTime: DateTime(2025, 11, 10, 9, 0),
      laboratories: ['Лаб. 138', 'Лаб. 201'],
    ),
    Exam(
      subjectName: 'Алгоритми и податочни структури',
      dateTime: DateTime(2025, 11, 12, 11, 0),
      laboratories: ['Амфитеатар', 'Лаб. 115'],
    ),
    Exam(
      subjectName: 'Бази на податоци',
      dateTime: DateTime(2025, 11, 14, 9, 30),
      laboratories: ['Лаб. 200АВ'],
    ),
    Exam(
      subjectName: 'Оперативни системи',
      dateTime: DateTime(2025, 11, 16, 13, 0),
      laboratories: ['Лаб. 120', 'Лаб. 121'],
    ),
    Exam(
      subjectName: 'Интернет технологии',
      dateTime: DateTime(2025, 11, 18, 10, 0),
      laboratories: ['Лаб. 215', 'Лаб. 216'],
    ),
    Exam(
      subjectName: 'Мрежни технологии',
      dateTime: DateTime(2025, 11, 20, 15, 0),
      laboratories: ['Лаб. 203', 'Лаб. 205'],
    ),
    Exam(
      subjectName: 'Веб програмирање',
      dateTime: DateTime(2025, 11, 22, 9, 0),
      laboratories: ['Лаб. 138', 'Лаб. 200В'],
    ),
    Exam(
      subjectName: 'Информациски системи',
      dateTime: DateTime(2025, 11, 24, 11, 0),
      laboratories: ['Амфитеатар'],
    ),
    Exam(
      subjectName: 'Дискретна математика',
      dateTime: DateTime(2025, 11, 26, 9, 0),
      laboratories: ['Лаб. 114', 'Лаб. 117'],
    ),
    Exam(
      subjectName: 'Математика 2',
      dateTime: DateTime(2025, 11, 28, 10, 30),
      laboratories: ['Амфитеатар', 'Лаб. 101'],
    ),
  ];
  @override
  void initState() {
    super.initState();
    exams.sort((a,b)=>a.dateTime.compareTo(b.dateTime));
  }

  Widget build(BuildContext context) {

    return Scaffold(appBar: AppBar(title: Text(widget.title)),backgroundColor: Colors.amberAccent, body: ExamList(exams:exams),
      bottomNavigationBar: BottomAppBar(
        color: Colors.green,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Text(
            "Вкупно испити: ${exams.length}",
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),);

  }
}



