import 'package:cmes/extensions/ui_extensions.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: context.scaledWidth(30),
      backgroundColor: const Color.fromRGBO(74, 186, 175, 1),
      child: Icon(
        FontAwesomeIcons.clipboardCheck,
        color: Colors.white,
        size: context.scaledWidth(30),
      ),
    );
  }
}
