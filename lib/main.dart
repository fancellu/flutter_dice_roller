import 'my_container.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(home: Scaffold(body: MyContainer(Colors.red, Colors.blue))),
  );
}
