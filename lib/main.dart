import 'package:flutter/material.dart';
import 'pages/ongkir_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Cek Ongkir',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const OngkirPage(),
    );
  }
}