import 'package:flutter/material.dart';

const colorList = <Color>[
  Colors.blue,
  Colors.teal,
  Colors.green,
  Colors.red,
];

class AppTheme {

  final int selectedColor;
  final bool isDarkmode;

  AppTheme({
    this.selectedColor = 0, this.isDarkmode = false
  }): assert(
    selectedColor >= 0,
    'Selected color must be greater than 0'
  );

  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    brightness: isDarkmode ? Brightness.dark : Brightness.light,
    colorSchemeSeed: colorList[selectedColor],
    appBarTheme: AppBarTheme(
      centerTitle: false,
    )
  );

  AppTheme copyWith({
    int? selectedColor,
    bool? isDarkMode
  }) => AppTheme(
    // Usa el proporiconado, si no viene, usa el que
    // ya tenemos
    selectedColor: selectedColor ?? this.selectedColor,
    isDarkmode: isDarkMode ?? this.isDarkmode,
  );

}