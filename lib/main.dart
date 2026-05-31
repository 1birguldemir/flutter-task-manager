import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/task_provider.dart';
import 'screens/home_screen.dart';
import 'screens/register_screen.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider( // TaskProvider'ı uygulama genelinde erişilebilir hale getirir
      create: (context) => TaskProvider(), 
      child: const TaskManagerApp() // Uygulamanın ana widget'ı
    )
  );
}

class TaskManagerApp extends StatelessWidget { 
  const TaskManagerApp({super.key}); 

  @override
  Widget build(BuildContext context) { // Uygulamanın temel yapısını oluşturur
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Sağ üstteki "DEBUG" yazısını kaldırır
      title: 'Task Manager',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
      ),
      home: const LoginScreen(), // Uygulama açıldığında LoginScreen'i gösterir
    );
  }
}