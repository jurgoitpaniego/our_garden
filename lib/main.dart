import 'package:flutter/material.dart';
import 'package:our_garden/app/our_garden_app.dart';
import 'package:our_garden/services/firebase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.initialize();
  runApp(const OurGardenApp());
}
