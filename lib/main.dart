import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() => runApp(const EcoScanApp());

class EcoScanApp extends StatelessWidget {
  const EcoScanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "EcoScan",
      theme: ThemeData(primarySwatch: Colors.green),
      home: const PantallaInicio(),
    );
  }
}
