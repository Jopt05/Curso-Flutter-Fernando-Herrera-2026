

import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class CustomBottomNavigationbar extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      elevation: 0,
      items: [
        BottomNavigationBarItem(
          icon: Icon(
            Icons.home_max
          ),
          label: 'Inicio'
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.label_outline
          ),
          label: 'Categorías'
        ),
        BottomNavigationBarItem(
          icon: Icon(
            Icons.favorite_outline
          ),
          label: 'Favoritos'
        ),
      ],
    );
  }
}