import 'package:flutter/material.dart';

class AppShadows {
  static const List<BoxShadow> buttonShadow = [
    BoxShadow(
      color: Color.fromARGB(86, 216, 210, 184), 
      offset: Offset(0, 0),
      blurRadius: 4.8,
      spreadRadius: 3,
    ),
  ];

  static List<BoxShadow> containerShadow = [
    const BoxShadow(
      color: Colors.black12, 
      offset: Offset(0, 2),
      blurRadius: 7,
      spreadRadius: 1,
    ),
  ];

  static List<BoxShadow> elementFocusShadow = [ 
    const BoxShadow(
      color: Color.fromARGB(102, 241, 234, 195), // #D7C3F1 con 40% de opacidad (0x66 en Hex)
      offset: Offset(1, 1), // X: 1, Y: 1
      blurRadius: 11, // Blur: 11
      spreadRadius: 3, // Spread: 3
    ),
  ];

  static List<BoxShadow> textButtonPressedShadow = [
    const BoxShadow(
      color: Color.fromARGB(255, 216, 206, 184), 
      offset: Offset(0, 0),
      blurRadius: 4.8,
      spreadRadius: 3,
    ),
  ];

}