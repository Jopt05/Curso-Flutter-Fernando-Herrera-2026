import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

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
        duration: Duration(
          seconds: 2
        ),
      )
    );

  }

  void openDialog( BuildContext context ) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          title: Text(
            'Estás seguro?'
          ),
          content: Text(
            'Texto de prueba'
          ),
          actions: [
            TextButton(
              child: Text('Cancelar'),
              onPressed: () {
                context.pop();
              },
            ),
            FilledButton(
              child: Text('Aceptar'),
              onPressed: () {
                context.pop();
              },
            )
          ],
        );
      },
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
                showAboutDialog(
                  context: context
                );
              },
              child: Text('Licencias usadas'),
            ),
            FilledButton.tonal(
              onPressed: () {
                openDialog(context);
              },
              child: Text('Mostrar diálogo'),
            )
          ],
        )
      ),
    );
  }
}