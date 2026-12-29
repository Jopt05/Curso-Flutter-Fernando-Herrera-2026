import 'package:flutter/material.dart';

class ProgressScreen extends StatelessWidget {

  static const name = 'progress_screen';

  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold (
      appBar: AppBar(
        title: Text(
          'Progress indicators'
        )
      ),
      body: _ProgressView(),
    );

  }
}

class _ProgressView extends StatelessWidget {
  const _ProgressView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    
    return Center(
      child: Column(
        children: [
          SizedBox(
            height: 30,
          ),
          Text(
            'Circular progress indicators'
          ),
          SizedBox(
            height: 30,
          ),
          CircularProgressIndicator(
            strokeWidth: 2,
            backgroundColor: Colors.white,
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            'Progress indicator controado'
          ),
          SizedBox(
            height: 30,
          ),
          _ControllerProgressIndicator()
        ],
      )  
    );

  }
}

class _ControllerProgressIndicator extends StatelessWidget {
  const _ControllerProgressIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: Stream.periodic(
        Duration(milliseconds: 300),
        (computationCount) {
          return (computationCount * 2) / 100;
        },
      ).takeWhile((element) => element < 100),

      builder: (context, snapshot) {

        final progressValue = snapshot.data ?? 0;

        return Padding(
          padding: EdgeInsetsGeometry.symmetric(
            horizontal: 20
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
        
              CircularProgressIndicator(
                strokeWidth: 2,
                backgroundColor: Colors.black12,
                value: progressValue,
              ),
        
              SizedBox(
                width: 20,
              ),
        
              Expanded(
                child: LinearProgressIndicator(
                  value: progressValue,
                ),
              ),
        
            ],
          ),
        );
      },
    );
  }
}