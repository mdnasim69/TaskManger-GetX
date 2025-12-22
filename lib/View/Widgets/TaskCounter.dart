
import 'package:flutter/material.dart';
import 'package:taskmanager/Data/Model/CountModel.dart';

class TaskCounter extends StatelessWidget {
  const TaskCounter({
    super.key, required this.countModel,
  });

  final CountModel countModel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: SizedBox(
        width:100,
        child: Card(
          elevation: 2,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0,vertical:4),
            child: Column(
              children: [
                Text(
                  countModel.count.toString(),
                  style: Theme.of(context)
                      .textTheme
                      .displayMedium!
                      .copyWith(fontWeight: FontWeight.bold),
                ),
                Text(countModel.id,style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(fontWeight: FontWeight.bold),),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
