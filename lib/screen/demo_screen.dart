import 'package:flutter/material.dart';
import 'package:working_with_widgets/widgets/alert_dialog.dart';
import 'package:working_with_widgets/widgets/dropdown_button.dart';
import 'package:working_with_widgets/widgets/futurebuilder_json.dart';
import 'package:working_with_widgets/widgets/search_bar.dart';

import '../widgets/listview_builder_json.dart';

class DemoScreen extends StatefulWidget {
 final String title;
  const DemoScreen({super.key, required this.title});

  @override
  State<DemoScreen> createState() => _DemoScreenState();
}

class _DemoScreenState extends State<DemoScreen> {

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      AlertDialogWidget(),
      ListviewBuilderWidget(),
      SearchBarWidget(),
      FutureBuilderJson(),
      DropDownButtonWidget(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(widget.title),
        ),
      ),
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.redAccent,
        unselectedItemColor: Colors.black87,
        currentIndex: currentIndex,
        onTap: (index){
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.screen_lock_portrait),
            label: 'AlertDialog',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.list),
            label: 'Listview',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'searchBar',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'FutureBuilder',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.abc),
            label: 'dropdown',
          ),
        ],

      ),
    );
  }
}


