import 'package:flutter/material.dart';

const colorList = <Color>[
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.red,
];

class AppTheme {

  final int selectedColor;

  AppTheme({
    required this.selectedColor
  }): assert(
    selectedColor >= 0,
    'Selected color must be greater than 0'
  );

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: AppBarTheme(
      centerTitle: false,
    )
  );

}