import 'package:flutter/material.dart';
import 'package:lab1/models/Exam.dart';

class ExamCard extends StatelessWidget{
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    bool isPassed = exam.dateTime.isBefore(DateTime.now());
    return GestureDetector(
        onTap: (){
          Navigator.pushNamed(context, '/details', arguments: exam);
        },
        child: Card(
          color: isPassed ? Colors.red : Colors.green.shade50,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: Colors.green, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Padding(
            padding: EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(exam.subjectName,style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),),
                SizedBox(height: 12,),
                Row(
                  children: [
                    const Icon(Icons.calendar_today,size: 16,color: Colors.grey,),
                    const SizedBox(width: 6,),
                    Text('${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',style: TextStyle(fontSize: 14),),
                  ],
                ),
                const SizedBox(height: 4,),
                Row(
                  children: [
                    const Icon(Icons.access_time,size: 16,color: Colors.grey,),
                    const SizedBox(width: 6,),
                    Text('${exam.dateTime.hour}:${exam.dateTime.minute.toString().padLeft(2, '0')}',style: TextStyle(fontSize: 14),),
                  ],
                ),
                const SizedBox(height: 8,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    const Icon(Icons.room,size: 16,color: Colors.grey,),
                    const SizedBox(width: 6,),
                    Expanded(child: Text(
                      exam.laboratories.join(', '),
                      style: const TextStyle(
                        fontSize: 14,overflow: TextOverflow.ellipsis,
                      ),
                    )),
                  ],
                ),

              ],
            ),
          ),
        )
    );
  }

}