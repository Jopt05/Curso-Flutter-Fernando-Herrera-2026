

import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:toktik/config/helpers/human_formats.dart';
import 'package:toktik/domain/entities/video_post.dart';

class VideoButtons extends StatelessWidget {

  final VideoPost video;

  const VideoButtons({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _CustomIconButton(
          iconColor: Colors.red,
          icon: Icons.favorite,
          value: 12321312,
        ),
        SizedBox(height: 20),
        _CustomIconButton(
          icon: Icons.remove_red_eye_outlined,
          value: 12321312,
        ),
        SizedBox(height: 20),
        SpinPerfect(
          child: _CustomIconButton(
            icon: Icons.play_circle_outline,
            value: 0,
          ),
          infinite: true,
          duration: Duration(seconds: 5),
        ),
      ],
    );
  }
}

class _CustomIconButton extends StatelessWidget {

  final int value;
  final IconData icon;
  final Color? color;

  const _CustomIconButton({
    super.key, 
    required this.value, 
    required this.icon, 
    iconColor
  }): color = iconColor ?? Colors.white;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(
          onPressed: () {
            
          },
          icon: Icon( icon ),
          color: color,
        ),
        (value == 0)
          ? Container()
          : Text('${ HumanFormats.humanReadableNumber(value.toDouble()) }')
      ],
    );
  }
}