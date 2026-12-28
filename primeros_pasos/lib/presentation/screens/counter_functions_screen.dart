import 'package:flutter/material.dart';

class CounterFunctionsScreen extends StatefulWidget {
  const CounterFunctionsScreen({super.key});

  @override
  State<CounterFunctionsScreen> createState() => _CounterFunctionsScreenState();
}

class _CounterFunctionsScreenState extends State<CounterFunctionsScreen> {

  int clickCounter = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Counter functions'),
        leading: IconButton(
          icon: Icon( Icons.refresh_rounded ),
          onPressed: () {
            clickCounter = 0;
            setState(() {});
          },
        ),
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
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          CustomFloatingButton(
            icon: Icons.plus_one,
            onPressed: () {
              clickCounter++;
              setState(() {});
            },
          ),
          SizedBox(
            height: 20,
          ),
          CustomFloatingButton(
            icon: Icons.exposure_minus_1_outlined,
            onPressed: () {
              clickCounter--;
              setState(() {});
            },
          )
        ],
      )
    );
  }
}

class CustomFloatingButton extends StatelessWidget {

  final IconData icon;
  final VoidCallback onPressed;

  const CustomFloatingButton({
    super.key, 
    required this.icon, 
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      shape: StadiumBorder(),
      onPressed: onPressed,
      child: Icon(
        icon
      ),
    );
  }
}