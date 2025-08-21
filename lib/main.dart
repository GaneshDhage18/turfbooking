import 'package:adminturfbooking/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform, // 👈 pass config here
  );
  runApp(const TurfBooking());
}

class TurfBooking extends StatelessWidget {
  const TurfBooking({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text("Firebase Initialized ✅")),
        body: const Center(child: Text("Welcome to Turf Booking")),
      ),
    );
  }
}
