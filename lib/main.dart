import 'package:flutter/material.dart';
import 'package:ucis_app/login_screen.dart';

void main() {
    WidgetsFlutterBinding.ensureInitialized();
runApp(const USCISTestApp());
} 

class USCISTestApp extends StatelessWidget {
  const USCISTestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'USCIS Study Tool',
      theme: ThemeData.dark(),
      home:  LoginScreen(),
    );
  }
}