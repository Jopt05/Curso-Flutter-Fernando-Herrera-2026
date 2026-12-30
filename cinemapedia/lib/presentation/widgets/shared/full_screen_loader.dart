import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class FullScreenLoader extends StatelessWidget {

  final messages = <String>[
    'Cargando películas',
    'Cargando populares',
    'Ya mero',
    'Esto tarda mucho...'
  ];

  Stream<String> getLoadingMessages() {
    return Stream.periodic(
      Duration(
        milliseconds: 1200
      ),
      (step) {
        return messages[step];
      }
    ).take(messages.length);
  }

  new({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Text('Espere por favor'),

          SizedBox(
            height: 10,
          ),

          CircularProgressIndicator(
            strokeWidth: 2,
          ),

          SizedBox(
            height: 10,
          ),

          StreamBuilder(
            stream: getLoadingMessages(),
            builder: (context, snapshot) {
              if( !snapshot.hasData ) 
              return Text('Cargando..');
              
              return Text(
                snapshot.data!
              );
            },
          )

        ],
      ),
    );
  }
}