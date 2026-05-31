import "package:flutter/material.dart";
import "../models/task.dart";
import '../services/api_service.dart';

class TaskProvider extends ChangeNotifier{

  List<Task> _tasks = [];   
  final ApiService _apiService = ApiService(); // ApiService sınıfından bir örnek oluşturuyoruz

  Future<void> LoadTasks() async { // Görevleri API'den çekmek için bir yöntem
    try{
      var fetchedTasks = await _apiService.fetchTasks(); // API'den görevleri çekiyoruz
      _tasks = fetchedTasks; // Çekilen görevleri _tasks listesine atıyoruz

      notifyListeners();
    }catch(e){
      print('Error fetching tasks: $e'); // Hata durumunda konsola hata mesajı yazdırıyoruz
    }
  }

  List<Task> get tasks => _tasks;

  void toggleTaskStatus(Task task){ // Görevin tamamlanma durumunu değiştiren bir yöntem
    task.completed = !task.completed;
    notifyListeners();
  }

  void addTask(Task newTask){
    _tasks.insert(0,newTask);// Yeni görevi listenin başına ekliyoruz
    notifyListeners();
  }

  void removeTask(Task task){
    _tasks.removeWhere((t)=> t.id == task.id); // Görevi listeden kaldırmak için removeWhere kullanıyoruz
    notifyListeners();
  }

  void updateTask(Task updatedTask){
    int index = _tasks.indexWhere((t)=> t.id == updatedTask.id); // Güncellenen görevin index'ini buluyoruz
    if(index!=-1){
      _tasks[index] = updatedTask; // Görevi güncelliyoruz
      notifyListeners();
    }
  }
}

