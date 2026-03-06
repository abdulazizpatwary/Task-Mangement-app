import 'package:flutter/material.dart';

class TaskSumaryCounterWidget extends StatelessWidget {
  const TaskSumaryCounterWidget({
    super.key, required this.title, required this.counter,

  });
  final String title;
  final String counter;



  @override
  Widget build(BuildContext context) {
    final textTheme=Theme.of(context).textTheme;
    return Card(

      elevation: 0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32,vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(counter,style: textTheme.titleLarge,),
            Text(title,style: textTheme.titleSmall,),

          ],
        ),
      ),
    );
  }
}