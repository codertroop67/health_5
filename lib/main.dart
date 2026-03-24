import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pedometer_provider.dart';
import 'pedometer_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PedometerProvider(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: PedometerScreen(),
      ),
    );
  }
}
