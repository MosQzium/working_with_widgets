import 'package:flutter/material.dart';

class DropDownButtonWidget extends StatefulWidget {
  const DropDownButtonWidget({super.key});

  @override
  State<DropDownButtonWidget> createState() => _DropDownButtonWidgetState();
}

class _DropDownButtonWidgetState extends State<DropDownButtonWidget> {

  String selectedFruit = 'Apple';

  List<String> fruits = [
    'Banana',
    'Grape',
    'Watermelon',
    'Orange',
    'Apple'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: DropdownButton(
          elevation: 10,
            focusColor: Colors.white,
            value: selectedFruit,
            items: fruits.map((fruit) {
              return DropdownMenuItem(
                  value: fruit,
                  child: Text(fruit),
              );
            }).toList(),
            onChanged: (value){
              setState(() {
                selectedFruit = value!;
              });
            },
        ),
      ),
    );
  }
}
