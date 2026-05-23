import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/task.dart';

class ApiService {
  Future<List<Task>> fetchTasks() async {
    var url = Uri.parse('https://jsonplaceholder.typicode.com/todos');
    var response = await http.get(url);

    if(response.statusCode == 200){
      var dataList = json.decode(response.body) as List; // JSON verisi bir liste olarak geliyor
      List<Task> tasks = []; // Boş bir liste oluşturuyoruz
      for( var item in dataList){ 
        tasks.add(Task.fromJson(item)); // Her bir JSON nesnesini Task modeline dönüştürüp listeye ekliyoruz
      }
      return tasks;
    }
    else{
      throw Exception('Failed to load tasks');
    }
  }
}