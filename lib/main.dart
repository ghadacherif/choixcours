import 'package:flutter/material.dart';
import 'home.dart';


void main(){
  runApp(MaterialApp(
    theme: ThemeData(
        scaffoldBackgroundColor: const Color.fromARGB(255, 255, 255, 255),
        appBarTheme: AppBarTheme(backgroundColor: const Color.fromARGB(255, 255, 255, 255))

    ),
  home: Home(),
  ));
}
