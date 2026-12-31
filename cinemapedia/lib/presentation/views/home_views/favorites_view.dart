import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class FavoritesView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Favorites view'
        ),
      ),
      body: Center(
        child: Text(
          'Favoritos'
        ),
      ),
    );
  }
}