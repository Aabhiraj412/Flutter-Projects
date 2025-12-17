import 'package:flutter/material.dart';

class Nav extends StatelessWidget {
  const Nav({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      // margin: const EdgeInsets.only(top: 10),
      width: double.infinity,
      color: const Color(0xff3D251e),
      alignment: Alignment.center,
      child: const Text(
        'Pass Generator',
        style: TextStyle(
          fontSize: 20,
          color: Colors.white,
        ),
      ),
    );
  }
}
