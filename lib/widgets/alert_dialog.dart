import 'package:flutter/material.dart';

class AlertDialogWidget extends StatefulWidget {
  const AlertDialogWidget({super.key});

  @override
  State<AlertDialogWidget> createState() => _AlertDialogWidgetState();
}

class _AlertDialogWidgetState extends State<AlertDialogWidget> {

  String text = '';
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Your name: $text'),
          const SizedBox(height: 10.0),
          IconButton(
              color: Colors.red,
              isSelected: true,
              style: ButtonStyle(
                backgroundColor: MaterialStatePropertyAll(Colors.black),
              ),
              onPressed: () async {
                final result = await myDialog(context);
                setState(() {
                  if(result != null){
                    text = result;
                  } else {
                    text = 'No Entry';
                  }
                });
              },
              icon: Icon(Icons.add)),
        ],
      ),
    );
  }
}

Future<String?> myDialog(BuildContext context) async {
  return showDialog(context: context, builder: (context){
    String name = '';
    final controller = TextEditingController();
    return AlertDialog(
      title: Text('Add you name Field'),
      content: TextField(
        controller: controller,
        decoration: InputDecoration(
          hintText: 'John Doe|',
          filled: true,
          fillColor: Colors.red,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide(width: 2.0, color: Colors.redAccent),
          ),
        ),
        onChanged: (value){
          name = value;
        },
      ),
      actions: [
        ElevatedButton(onPressed: (){
          Navigator.pop(context);
          controller.dispose();
        }, child: Text('Cancel')),
        ElevatedButton(onPressed: (){
          Navigator.pop(context, name);
        }, child: Text('Done')),
      ],
    );
  });
}
