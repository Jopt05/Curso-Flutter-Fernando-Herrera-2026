import 'package:flutter/material.dart';

const cards = <Map<String, dynamic>> {
  { 'elevation': 0.0, 'label': 'Elevation 0' },
  { 'elevation': 1.0, 'label': 'Elevation 1' },
  { 'elevation': 2.0, 'label': 'Elevation 2' },
  { 'elevation': 3.0, 'label': 'Elevation 3' },
  { 'elevation': 4.0, 'label': 'Elevation 4' },
  { 'elevation': 5.0, 'label': 'Elevation 5' },
};

class CardsScreen extends StatelessWidget {

  static const name = 'card_screen';

  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cards screen'),
      ),
      body: _CardsView(),
    );
  }
}

class _CardsView extends StatelessWidget {
  const _CardsView({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    
    return SingleChildScrollView(
      child: Column(
        children: [
      
          ...cards.map((card) => _CartType1(
            elevation: card['elevation'],
            label: card['label'],
          )),
          ...cards.map((card) => _CartType2(
            elevation: card['elevation'],
            label: card['label'],
          )),
          ...cards.map((card) => _CartType3(
            elevation: card['elevation'],
            label: card['label'],
          )),
          ...cards.map((card) => _CartType4(
            elevation: card['elevation'],
            label: card['label'],
          )),

          SizedBox(
            height: 100,
          )
      
        ],
      ),
    );
    
  }
}

class _CartType1 extends StatelessWidget {

  final String label;
  final double elevation;

  const _CartType1({super.key, required this.label, required this.elevation});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation,
      child: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(
          10,
          5,
          10,
          10
        ),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon( Icons.more_vert_outlined ),
                onPressed: () {
                  
                },
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(label),
            )
          ],
        ),
      ),
    );
  }
}

class _CartType2 extends StatelessWidget {

  final String label;
  final double elevation;

  const _CartType2({super.key, required this.label, required this.elevation});

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return Card(
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: colors.primary,
        ),
        borderRadius: BorderRadius.circular(12)
      ),
      elevation: elevation,
      child: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(
          10,
          5,
          10,
          10
        ),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon( Icons.more_vert_outlined ),
                onPressed: () {
                  
                },
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(label),
            )
          ],
        ),
      ),
    );
  }
}

class _CartType3 extends StatelessWidget {

  final String label;
  final double elevation;

  const _CartType3({super.key, required this.label, required this.elevation});

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return Card(
      color: colors.secondary,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: colors.primary,
        ),
        borderRadius: BorderRadius.circular(12)
      ),
      elevation: elevation,
      child: Padding(
        padding: EdgeInsetsGeometry.fromLTRB(
          10,
          5,
          10,
          10
        ),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: IconButton(
                icon: Icon( Icons.more_vert_outlined ),
                onPressed: () {
                  
                },
              ),
            ),
            Align(
              alignment: Alignment.bottomLeft,
              child: Text(label),
            )
          ],
        ),
      ),
    );
  }
}

class _CartType4 extends StatelessWidget {

  final String label;
  final double elevation;

  const _CartType4({super.key, required this.label, required this.elevation});

  @override
  Widget build(BuildContext context) {

    final colors = Theme.of(context).colorScheme;

    return Card(
      clipBehavior: Clip.hardEdge,
      color: colors.secondary,
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: colors.primary,
        ),
        borderRadius: BorderRadius.circular(12)
      ),
      elevation: elevation,
      child: Stack(
        children: [
      
          Image.network(
            'https://picsum.photos/id/${elevation.toInt()}/500/250',
            height: 350,
            fit: BoxFit.cover,
          ),
      
          Align(
            alignment: Alignment.topRight,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20))
              ),
              child: IconButton(
                icon: Icon( Icons.more_vert_outlined ),
                onPressed: () {
                  
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}