import "package:flutter/material.dart";
import "../models/task.dart";
import '../services/api_service.dart';

class TaskProvider extends ChangeNotifier{

  List<Task> _tasks = [];   
  final ApiService _apiService = ApiService(); // ApiService sınıfından bir örnek oluşturuyoruz

  Future<void> LoadTasks() async {
    try{
      var fetchedTasks = await _apiService.fetchTasks(); // API'den görevleri çekiyoruz
      _tasks = fetchedTasks; // Çekilen görevleri _tasks listesine atıyoruz

      notifyListeners();
    }catch(e){
      print('Error fetching tasks: $e'); // Hata durumunda konsola hata mesajı yazdırıyoruz
    }
  }

  List<Task> get tasks => _tasks;

  void addTask(Task newTask){
    _tasks.add(newTask);
    notifyListeners();
  }
}

