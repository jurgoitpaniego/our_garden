import 'package:flutter/material.dart';
import 'package:our_garden/features/landing/landing_home_page.dart';

class OurGardenApp extends StatelessWidget {
  const OurGardenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Our Garden',
      theme: ThemeData(
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFB08B6F)),
        scaffoldBackgroundColor: const Color(0xFFF6EFE2),
        useMaterial3: true,
      ),
      home: const LandingHomePage(),
    );
  }
}
