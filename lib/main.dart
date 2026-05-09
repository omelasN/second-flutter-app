import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:my_second_app/home_page.dart';
import 'package:my_second_app/greet_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MyAppState(),
      child: MaterialApp(
        title: 'Greeting App',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        ),
        initialRoute: '/home',
        routes: {
          '/home': (context) => MyHomePage(),
          '/greet': (context) => GreetingPage(),
        },
      ),
    );
  }
}
