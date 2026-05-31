import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../models/task.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) { 
    var taskProvider = Provider.of<TaskProvider>(context); // TaskProvider'ı context üzerinden alır
    return Scaffold(
      appBar: AppBar(title: const Text('Task Manager')),
      body: ListView.builder( 
        itemCount: taskProvider.tasks.length,
        itemBuilder: (context,index){
          var task = taskProvider.tasks[index];

          return ListTile( 
            title: Text(task.title),
            leading: Checkbox( // Görevin tamamlanma durumunu göstermek ve değiştirmek için bir Checkbox widget'ı
              value: task.completed,
              onChanged: (value){
                taskProvider.toggleTaskStatus(task);
              }
            ),
            trailing: Row( // Görevi düzenleme ve silme butonlarını içeren bir Row widget'ı
              mainAxisSize: MainAxisSize.min, // Row'un minimum genişliğe sahip olmasını sağlar
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color:Colors.blue),
                  onPressed: (){
                    showUpdateDialog(context, task, taskProvider); // Görevi düzenlemek için bir dialog gösterir
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: (){
                    taskProvider.removeTask(task); // Görevi siler
                  },
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){
          showDialog( // Görev ekleme dialogunu gösterir
            context: context, // Dialogu göstermek için context'i kullanır
            builder: (context) {
              TextEditingController taskController = TextEditingController(); // Görev başlığı için bir TextEditingController oluşturur
              return AlertDialog(
                title: Text('New Task'), // Dialog başlığı
                content: TextField(
                  controller: taskController),
                  actions: [ // Dialogun altındaki butonlar
                    TextButton(
                      onPressed: (){
                        Navigator.pop(context); // Dialogu kapatır
                      },
                      child: Text('Cancel') // İptal butonu
                    ),
                    ElevatedButton(
                      onPressed: (){
                        if(taskController.text.isNotEmpty){
                          Task newTask = Task(
                            id: DateTime.now().millisecondsSinceEpoch, // Benzersiz bir ID oluşturur
                            title: taskController.text, // TextField'dan alınan başlığı kullanır
                            completed: false, // Yeni görev varsayılan olarak tamamlanmamış olarak oluşturulur
                          );
                          taskProvider.addTask(newTask);

                          Navigator.pop(context); // Dialogu kapatır
                        }
                      },
                      child: Text('Add') // Ekle butonu
                    ),
                  ], // Görev başlığı girişi için bir TextField
                );
            }
          ,);
      },
      child: const Icon(Icons.add), //Üzerine "+" ikonu ekler
      ),
    );
  }
  void showUpdateDialog(BuildContext context, Task task, TaskProvider taskProvider){
    TextEditingController taskController = TextEditingController(text: task.title);
    showDialog(
      context: context,
      builder: (context){
        return AlertDialog(
          title: const Text('Update Task'),
          content: TextField(
            controller: taskController,
          ),
          actions:[
            TextButton(
              onPressed:() {
                Navigator.pop(context);
              },
              child: const Text('Cancel')
            ),
            ElevatedButton(
              onPressed: () {
                if(taskController.text.isNotEmpty){
                  Task updatedTask = Task(
                    id: task.id,
                    title: taskController.text, // TextField'dan alınan yeni başlığı kullanır
                    completed: task.completed, // Mevcut tamamlanma durumunu korur
                  );
                  taskProvider.updateTask(updatedTask); // Görevi günceller
                  Navigator.pop(context); // Dialogu kapatır
                }
              },
              child: const Text('Update')
            ),
          ],
        );
      }
    );
  }
}