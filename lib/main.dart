import 'my_container.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(body: MyContainer(Colors.red, Colors.blue)),
    ),
  );
}
