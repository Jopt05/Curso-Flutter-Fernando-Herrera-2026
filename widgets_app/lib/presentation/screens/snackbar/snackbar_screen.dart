import 'package:flutter/material.dart';

class SnackbarScreen extends StatelessWidget {

  static const name = 'snackbar_screen';

  const SnackbarScreen({super.key});

  

  void showCustomSnackbar( BuildContext context ) {

    ScaffoldMessenger.of(context).clearSnackBars();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Hola mundo'
        ),
        action: SnackBarAction(
          label: 'Cerrar',
          onPressed: () {
            
          },
        ),
      )
    );

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Snackbars y diálogos'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        label: Text('Mostrar snackbar'),
        onPressed: () => showCustomSnackbar(context),
        icon: Icon(
          Icons.remove_red_eye
        ),
      ),

      body: Center(
        child: Column(
          children: [
            FilledButton.tonal(
              onPressed: () {
                
              },
              child: Text('Licencias usadas'),
            ),
            FilledButton.tonal(
              onPressed: () {
                
              },
              child: Text('Mostrar diálogo'),
            )
          ],
        )
      ),
    );
  }
}