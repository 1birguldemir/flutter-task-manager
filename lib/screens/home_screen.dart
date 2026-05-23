import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var taskProvider = Provider.of<TaskProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager')),
      body: ListView.builder(
        itemCount: taskProvider.tasks.length,
        itemBuilder: (context,index){
          var task = taskProvider.tasks[index];

          return ListTile(
            title: Text(task.title),
            leading: Checkbox(
              value: task.completed,
              onChanged: (value){

              }
            )
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          taskProvider.LoadTasks();
      },
      child: const Icon(Icons.add), //Üzerine "+" ikonu ekler
      ),
    );
  }
}