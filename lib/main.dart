import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tasbeeh_app/views/pages/home_page.dart';
import 'package:tasbeeh_app/views/pages/start_screen.dart';

void main() {
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const Myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: StartScreen(),
    );
  }
}
