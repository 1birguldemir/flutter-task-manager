import 'package:flutter/material.dart';
import 'package:task_manager/screens/home_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Center(
        child: Padding(padding: EdgeInsets.all(24.0),
          child: Column(children: [
            TextFieldMethod(),
            const SizedBox(height: 20),
            TextFieldMethod(label: 'Password', isPassword: true),
            const SizedBox(height: 30),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.deepPurple,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                // Giriş işlemi burada gerçekleştirilecek
                Navigator.pushReplacement(context, 
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  ); // Giriş işlemi tamamlandıktan sonra HomeScreen'e yönlendirir
              }, 
              child: const Text('Login', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
            TextButton( // Kayıt sayfasına yönlendiren buton
              onPressed: (){
                Navigator.push(context,
                  MaterialPageRoute(builder: (context) => const RegisterScreen()),
                );
              },
              child: const Text(
                'Don\'t have an account? Register',
              style: TextStyle(
                color: Colors.deepPurple,
                fontWeight: FontWeight.bold,
              ),
            ),
          ), // Butonun üzerinde "Don't have an account? Register" yazısı gösterir
          ],)
        ,)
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