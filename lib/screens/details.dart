import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/Exam.dart';

class DetailsPage extends StatelessWidget{
  const DetailsPage({super.key});

  String _remainingTime(DateTime examDate) {
    final now = DateTime.now();
    Duration diff = examDate.difference(now);

    if (diff.isNegative) {
      return 'Испитот е завршен!';
    }

    int days = diff.inDays;
    int hours = diff.inHours.remainder(24);

    String dayText = days == 1 ? 'ден' : 'дена';
    String hourText = hours == 1 ? 'час' : 'часа';

    return '$days $dayText и $hours $hourText.';
  }

  @override
  Widget build(BuildContext context) {

    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    return Scaffold(
      appBar: AppBar(title: Text(exam.subjectName),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,),
      body: Padding(padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exam.subjectName,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22),),
            const SizedBox(height: 15,),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text(
                  '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            Row(
              children: [
                const Icon(Icons.access_time, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Text(
                  '${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
                  style: const TextStyle(fontSize: 16),
                ),
              ],
            ),
            const SizedBox(height: 10,),
            //prostorii
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Icon(Icons.room, size: 20, color: Colors.grey),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    exam.laboratories.join(', '),
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),

            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.timer, size: 20, color: Colors.grey),
                const SizedBox(width: 10),
                Flexible(
                  child: Text(
                    'Преостанато време : ${_remainingTime(exam.dateTime)}',
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    softWrap: true,
                    overflow: TextOverflow.visible,
                  ),
                ),
              ],
            ),
          ],
        ),),
    );
  }
}