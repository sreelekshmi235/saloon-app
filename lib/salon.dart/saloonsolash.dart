import 'dart:async';

import 'package:flutter/material.dart';
import 'package:saloon_booking/salon.dart/registeration.dart';

class splashex extends StatefulWidget {
  const splashex({super.key});

  @override
  State<splashex> createState() => _splashexState();
}

class _splashexState extends State<splashex> {
  void initState(){
    super.initState();
    Timer(Duration(seconds: 3),()
    {
      Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SaloonRegister()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('welcome'),
      ),
      body: Center(
        child: Image(image: NetworkImage(''))
      ),
    );
  }
}