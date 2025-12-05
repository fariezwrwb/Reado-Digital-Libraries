import 'package:flutter/material.dart';
import 'package:ukl_2025/Pages/homepage.dart';
import 'package:ukl_2025/Pages/linimasa.dart';
import 'package:ukl_2025/Pages/profil.dart';
import 'package:ukl_2025/Pages/login.dart';
import 'package:ukl_2025/Pages/splashscreen.dart';
import 'package:ukl_2025/Pages/register.dart';

import 'package:ukl_2025/Models/book.dart';

const Color readoPrimary = Color(0xFF007AFF);
const Color readoBackground = Color(0xFFFFFFFF);
const Color readoText = Color.fromARGB(255, 45, 45, 49);
const Color readoTextSecondary = Color.fromARGB(255, 156, 224, 255);
const Color readoBackgroundPage = Color.fromARGB(255, 0, 18, 27);
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Reado Digital Library',
      initialRoute: '/',
      routes: {
        '/login': (context) => const Login(),
        '/homepage': (context) => const Homepage(),
        '/linimasa': (context) => const Linimasa(),
        '/profile': (context) => const ProfilePage(),
        '/': (context) => const splashscreen(),
        '/register': (context) => const Register(),
      },
      theme: ThemeData( colorScheme: ColorScheme.fromSeed(seedColor: readoBackgroundPage, brightness: Brightness.light)
       
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
