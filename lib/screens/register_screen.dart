import 'package:flutter/material.dart';
import 'package:task_manager/screens/home_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Center(
        child: Padding (padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Sütunu ortalamak için
            children: [TextFieldMethod(),
            const SizedBox(height: 20), // Email ve Password alanları arasına boşluk ekler
            TextFieldMethod(label: 'Password',isPassword: true),
            const SizedBox(height: 20), // Password ve Confirm Password alanları arasına boşluk ekler
            TextFieldMethod(label: 'Confirm Password',isPassword: true),
            const SizedBox (height: 30), // Confirm Password ve Register butonu arasına boşluk ekler]
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50), // Butonun genişliğini ekranın tamamına yayar
                backgroundColor: Colors.deepPurple, // Butonun arka plan rengini belirler
                foregroundColor: Colors.white, // Butonun metin rengini belirler
              ),
              onPressed: () {
                // Kayıt işlemi burada gerçekleştirilecek
                Navigator.pushReplacement(context, 
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  ); // Kayıt işlemi tamamlandıktan sonra HomeScreen'e yönlendirir
              }, 
              child: const Text('Register', style: TextStyle(fontSize: 18)), // Butonun üzerinde "Register" yazısı gösterir,
            )
            ], //
          ),
          ),
      ),
    );
  }

  TextField TextFieldMethod({String label = 'Email', bool isPassword = false}) {
    return TextField(
      obscureText: isPassword, // Şifre alanı ise metni gizler
            decoration : InputDecoration(
              labelText: label,
              border:const OutlineInputBorder(),
            )
          );
  }
}