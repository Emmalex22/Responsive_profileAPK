import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'app/views/profile_view.dart';
import 'app/bindings/profile_binding.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Responsive Profile App",
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      initialBinding: ProfileBinding(), // attach controller
      home: const ProfileView(),
    );
  }
}