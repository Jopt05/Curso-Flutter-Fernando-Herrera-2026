import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ButtonsScreen extends StatelessWidget {

  static const name = 'buttons_screen';

  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Buttons screen'),
      ),
      body: _ButtonsView(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.pop();
        },
        child: Icon( Icons.chevron_left ),
      ),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsetsGeometry.symmetric(
          horizontal: 10,
          vertical: 20
        ),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                
              },
              child: Text('Elevated Button'),
            ),
            ElevatedButton(
              onPressed: null,
              child: Text('Elevated Disabled'),
            ),
            ElevatedButton.icon(
              onPressed: () {},
              icon: Icon(
                Icons.access_alarm_rounded
              ),
              label: Text('Elevated icon button'),
            ),
            FilledButton(
              onPressed: () {
                
              },
              child: Text('Filled buton'),
            ),
            FilledButton.icon(
              onPressed: () {
                
              },
              icon: Icon(
                Icons.read_more
              ),
              label: Text('Filled icon button'),
            ),

            OutlinedButton(
              onPressed: () {
                
              },
              child: Text('Outlined button'),
            ),
            OutlinedButton.icon(
              onPressed: () {
                
              },
              icon: Icon( Icons.abc_rounded ),
              label: Text('Outlined Icon'),
            ),

            TextButton(
              onPressed: () {
                
              },
              child: Text('Text button'),
            ),

            TextButton.icon(
              onPressed: () {
                
              },
              label: Text('Text button icon'),
              icon: Icon( Icons.ac_unit ),
            ),

            InkWell(
              onTap: () {
                
              },
              child: Padding(
                padding: EdgeInsetsGeometry.symmetric(
                  horizontal: 20,
                  vertical: 10
                ),
                child: Text('Botón custom'),
              ),
            )
          ],
        ),
      ),
    );
  }
}