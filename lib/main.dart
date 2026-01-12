import 'package:flutter/material.dart';
import 'package:saloon_booking/salon.dart/loginsaloon.dart';

import 'package:saloon_booking/salon.dart/services/Saloonhomeprofile.dart';
import 'package:saloon_booking/salon.dart/services/confirmpage.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home:SaloonLogin()
    );
  }
}
