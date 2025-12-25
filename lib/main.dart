import 'package:flutter/material.dart';
// import 'package:news_app/pages/details.dart';
import 'package:news_app/pages/home.dart';
import 'package:news_app/pages/profile.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.blue),
      ),
      // home: const HomePage(),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomePage(),
        '/profile': (context) => const Profile(),
        // '/details': (context) => const Details(),
      },
    );
  }
}
