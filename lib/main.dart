import 'package:flutter/material.dart';
import 'package:ujian/presentation/tampilan_zakat.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: ScreenZakat());
  }
}
