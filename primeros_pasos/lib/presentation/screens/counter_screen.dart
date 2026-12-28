import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {

  int clickCounter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter screen'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${clickCounter}', 
              style: TextStyle( fontSize: 160, fontWeight: FontWeight.w100 ),
            ),
            Text(
              (clickCounter >= 1) ? 'Cantidad de clicks' : 'Sin clicks',
              style: TextStyle( fontSize: 25, fontWeight: FontWeight.w100 )
            )
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          clickCounter++;  
          setState(() {
          });
        },
        child: Icon(
          Icons.plus_one
        ),
      ),
    );
  }
}