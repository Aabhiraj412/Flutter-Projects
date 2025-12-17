import 'dart:math';
import 'package:flutter/material.dart';
import '../Components/nav.dart';

class AppPro extends StatefulWidget {
  const AppPro({super.key});

  @override
  State<AppPro> createState() => _AppProState();
}

class _AppProState extends State<AppPro> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController lengthController = TextEditingController();

  String password = '';
  bool generated = false;

  bool lower = true;
  bool upper = false;
  bool number = false;
  bool symbol = false;

  String create(String characters, int passLength) {
    final rand = Random();
    String res = '';
    for (int i = 0; i < passLength; i++) {
      res += characters[rand.nextInt(characters.length)];
    }
    return res;
  }

  void generatePassString(int passLength) {
    String charList = '';

    const upperChar = 'QWERTYUIOPASDFGHJKLZXCVBNM';
    const lowerChar = 'qwertyuiopasdfghjklzxcvbnm';
    const nums = '0147852369';
    const syms = '~!@#\$%^&*()_+{}|:"<>?`-=[];,./';

    if (lower) charList += lowerChar;
    if (upper) charList += upperChar;
    if (number) charList += nums;
    if (symbol) charList += syms;

    setState(() {
      password = create(charList, passLength);
      generated = true;
    });
  }

  void reset() {
    lengthController.clear();
    setState(() {
      password = '';
      generated = false;
      lower = true;
      upper = false;
      number = false;
      symbol = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffedc9af),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            children: [
              const Nav(),

              Padding(
                padding: const EdgeInsets.all(12),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      /// PASSWORD LENGTH
                      Row(
                        children: [
                          const Text(
                            'Password Length:',
                            style: TextStyle(fontSize: 15),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextFormField(
                              controller: lengthController,
                              keyboardType: TextInputType.number,
                              decoration: InputDecoration(
                                hintText: 'Ex: 8',
                                filled: true,
                                fillColor: Colors.white,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(20),
                                  borderSide:
                                      const BorderSide(color: Colors.black, width: 2),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Required Field';
                                }
                                final len = int.tryParse(value);
                                if (len == null) {
                                  return 'Invalid number';
                                }
                                if (len < 4) {
                                  return 'Length must be at least 4';
                                }
                                if (len > 16) {
                                  return 'Length cannot exceed 16';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      buildCheckbox('Include Lowercase', lower,
                          (v) => setState(() => lower = v)),
                      buildCheckbox('Include Uppercase', upper,
                          (v) => setState(() => upper = v)),
                      buildCheckbox('Include Numbers', number,
                          (v) => setState(() => number = v)),
                      buildCheckbox('Include Symbols', symbol,
                          (v) => setState(() => symbol = v)),

                      const SizedBox(height: 20),

                      /// BUTTONS
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          ElevatedButton(
                            style: buttonStyle(),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                generatePassString(
                                  int.parse(lengthController.text),
                                );
                              }
                            },
                            child: const Text('Generate Pass'),
                          ),
                          ElevatedButton(
                            style: buttonStyle(),
                            onPressed: reset,
                            child: const Text('Reset'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              /// RESULT
              if (generated)
                Container(
                  margin: const EdgeInsets.all(10),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  child: Column(
                    children: [
                      const Text(
                        'Password',
                        style: TextStyle(fontSize: 20),
                      ),
                      SelectableText(
                        password,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildCheckbox(
      String title, bool value, Function(bool) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Checkbox(
            value: value,
            activeColor: const Color(0xff3D251e),
            onChanged: (v) => onChanged(v!),
          ),
        ],
      ),
    );
  }

  ButtonStyle buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: const Color(0xff3D251e),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      // width: 130,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Colors.black, width: 2),
      ),
    );
  }
}
