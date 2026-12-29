import 'package:flutter/material.dart';

class UiControlsScreen extends StatelessWidget {

  static const name = 'ui_controls_screen';

  const UiControlsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('UI Controls'),
      ),

      body: _UIControlsView(),
    );
  }
}

class _UIControlsView extends StatefulWidget {
  const _UIControlsView({
    super.key,
  });

  @override
  State<_UIControlsView> createState() => _UIControlsViewState();
}

enum Transportation {
  car, plane, boat, submarine
}

class _UIControlsViewState extends State<_UIControlsView> {

  bool isDeveloper = true;
  Transportation selectedTransportation = Transportation.car;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: ClampingScrollPhysics(),
      children: [

        SwitchListTile(
          title: Text('Developer mode?'),
          subtitle: Text('Controles adicionales'),
          value: isDeveloper,
          onChanged: (value) {
            setState(() {
              isDeveloper = !isDeveloper;
            });
          },
        ),

        RadioGroup(
          groupValue: selectedTransportation,
          onChanged: (value) {
            if(value == null) return;
            setState(() {
              selectedTransportation = value;
            });
          },
          child: RadioListTile(
            title: Text('Carro'),
            value: Transportation.car,
          ),
        ),
        RadioGroup(
          groupValue: selectedTransportation,
          onChanged: (value) {
            if(value == null) return;
            setState(() {
              selectedTransportation = value;
            });
          },
          child: RadioListTile(
            title: Text('Bote'),
            value: Transportation.boat,
          ),
        ),
        RadioGroup(
          groupValue: selectedTransportation,
          onChanged: (value) {
            if(value == null) return;
            setState(() {
              selectedTransportation = value;
            });
          },
          child: RadioListTile(
            title: Text('Submarino'),
            value: Transportation.submarine,
          ),
        )

      ],
    );
  }
}