

import 'package:flutter/material.dart';

class MenuItem {

  final String title;
  final String subtitle;
  final String link;
  final IconData icon;

  const MenuItem({required this.title, required this.subtitle, required this.link, required this.icon});

}

const appMenuItems = <MenuItem>[

  MenuItem(
    title: 'Botones',
    subtitle: 'Varios botones de Flutter',
    link: '/buttons',
    icon: Icons.smart_button_outlined
  ),
  MenuItem(
    title: 'Tarjetas',
    subtitle: 'Contenedores estilizados',
    link: '/cards',
    icon: Icons.credit_card
  ),
  MenuItem(
    title: 'Progress Indicators',
    subtitle: 'Generales y controlados',
    link: '/progress',
    icon: Icons.refresh_rounded
  ),
  MenuItem(
    title: 'Snackbars',
    subtitle: 'Snackbars y diálogos',
    link: '/snackbars',
    icon: Icons.bar_chart
  ),
  MenuItem(
    title: 'Animated container',
    subtitle: 'Stateful widget animado',
    link: '/animated',
    icon: Icons.check_box_outline_blank_rounded
  ),
  MenuItem(
    title: 'UI - Controls + Tiles',
    subtitle: 'Serie de controles',
    link: '/ui-controls',
    icon: Icons.car_rental_outlined
  ),
  MenuItem(
    title: 'Introducción a la aplicación',
    subtitle: 'Pequeño tutorial introductorio',
    link: '/tutorial',
    icon: Icons.accessible_rounded
  ),
  MenuItem(
    title: 'Infinitescroll y pull',
    subtitle: 'Listas infinitas',
    link: '/infinite',
    icon: Icons.list_alt_rounded
  ),
  MenuItem(
    title: 'Counter screen',
    subtitle: 'Contador',
    link: '/counter',
    icon: Icons.plus_one
  ),
  MenuItem(
    title: 'Theme changer screen',
    subtitle: 'Cambiar tema',
    link: '/theme-changer',
    icon: Icons.dark_mode
  ),

];