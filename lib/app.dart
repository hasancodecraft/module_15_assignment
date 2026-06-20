import 'package:flutter/material.dart';

import 'personal_profile_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Module 15 Assignment',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xffF7F7F7),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xff0B82F1),
        ),
      ),
      home: const PersonalProfileScreen(),
    );
  }
}
