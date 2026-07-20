import 'package:flutter/material.dart';
import 'package:videogamesmarket/Inicio%20de%20Sesion/iniciarSesion.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material App',
      home: Iniciarsesion(),
      debugShowCheckedModeBanner: false,
    );
  }
}
