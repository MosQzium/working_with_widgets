import 'package:flutter/material.dart';

class SearchBarWidget extends StatefulWidget {
  const SearchBarWidget({super.key});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {

  late final List<Map<String, dynamic>> fruitList;
  late List<Map<String, dynamic>> fruits;


  @override
  void initState() {
    super.initState();
    fruitList = [
      {'name': 'Apply', 'quantity': 12},
      {'name': 'Grape', 'quantity': 7},
      {'name': 'Watermelon', 'quantity': 8},
      {'name': 'Mango', 'quantity': 41},
      {'name': 'Orange', 'quantity': 32},
      {'name': 'Banana', 'quantity': 23},
    ];
    fruits = List.of(fruitList);
  }

  void searchLogic(String value){
    final val = value.trim().toLowerCase();

    setState(() {
      if(val.isEmpty){
        setState(() {
          fruits = List.of(fruitList);
        });
      }
      else{
        setState(() {
          fruits = fruitList.where((element){
            return element['name'].toLowerCase().contains(val) ||
                element['quantity'].toString().contains(val);
          }).toList();
        });
      }

    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(minWidth: 400.0, maxWidth: 500.0),
            child: Padding(
                padding: const EdgeInsets.all(8.0),
              child: TextField(
                decoration: const InputDecoration(
                  hintText: 'Search your Fruits',
                ),
                onChanged: (value){
                  searchLogic(value);
                },
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: fruits.length,
              itemBuilder: (context, index){
                final fruit = fruits[index];
                return Card(
                  elevation: 12.0,
                  color: Colors.redAccent,
                  child: ListTile(
                    title: Text(fruit['name'],),
                    subtitle: Text(fruit['quantity'].toString()),
                  ),
                );
              }),
          )
        ],
      ),
    );
  }
}
