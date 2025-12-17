import 'package:flutter/material.dart';

class Nav extends StatelessWidget {
  const Nav({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      // margin: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(top: 30),
      width: double.infinity,
      color: const Color(0xff2196F3),
      alignment: Alignment.center,
      child: const Text(
        'COLOR PICKER',
        style: TextStyle(
          fontSize: 30,
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
