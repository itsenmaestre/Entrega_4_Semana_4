import 'package:flutter/material.dart';
import 'package:flutter_application_3/ui/user/list.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mis usuarios',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF318553),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFEAF7EE),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2F7D4A),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 2,
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(),
        ),
      ),
      home: const UserList(),
    );
  }
}
