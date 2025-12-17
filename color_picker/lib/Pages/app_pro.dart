import 'dart:math';
import 'package:flutter/material.dart';
import '../Components/nav.dart';

class AppPro extends StatefulWidget {
  const AppPro({super.key});

  @override
  State<AppPro> createState() => _AppProState();
}

class _AppProState extends State<AppPro> {
  String bgcolor1 = '#000000';
  String bgcolor2 = '#ffffff';
  String bgcolor3 = '#ffffff';
  String bgcolor4 = '#000000';
  String bgcolor5 = '#000000';
  String bgcolor6 = '#ffffff';

  final String hexRange = 'a1b2c3d4e5f60798';
  final Random random = Random();

  String generateColor() {
    String code = '#';
    for (int i = 0; i < 6; i++) {
      code += hexRange[random.nextInt(16)];
    }
    return code;
  }

  void create() {
    setState(() {
      bgcolor1 = generateColor();
      bgcolor2 = generateColor();
      bgcolor3 = generateColor();
      bgcolor4 = generateColor();
      bgcolor5 = generateColor();
      bgcolor6 = generateColor();
    });
  }

  Color hexToColor(String hex) {
    return Color(int.parse(hex.replaceFirst('#', '0xff')));
  }

  Widget colorBox(String hexColor) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: hexToColor(hexColor),
          border: Border.all(color: Colors.black),
        ),
        child: Center(
          child: SelectableText(
            hexColor,
            style: const TextStyle(
              fontSize: 20,
              color: Colors.white,
              backgroundColor: Color(0xff2196af),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const Nav(),

          Expanded(
            child: Row(
              children: [
                colorBox(bgcolor1),
                colorBox(bgcolor2),
              ],
            ),
          ),

          Expanded(
            child: Row(
              children: [
                colorBox(bgcolor3),
                colorBox(bgcolor4),
              ],
            ),
          ),

          Expanded(
            child: Row(
              children: [
                colorBox(bgcolor5),
                colorBox(bgcolor6),
              ],
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: create,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xff2196F3),
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
                vertical: 15,
              ),
            ),
            child: const Text(
              'Change Colors',
              style: TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
