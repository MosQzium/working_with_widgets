import 'package:flutter/material.dart';
import 'package:working_with_widgets/student_model.dart';

class ListviewBuilderWidget extends StatefulWidget {
  const ListviewBuilderWidget({super.key});
  @override
  State<ListviewBuilderWidget> createState() => _ListviewBuilderWidgetState();
}

class _ListviewBuilderWidgetState extends State<ListviewBuilderWidget> {

  int count = 0;
  List<Map<String, dynamic>> data = [
    {'name': 'John Doe', 'age': 24, 'grade': 85},
    {'name': 'John Doe', 'age': 24, 'grade': 85},
    {'name': 'John Doe', 'age': 24, 'grade': 85},
    {'name': 'John Doe', 'age': 24, 'grade': 85},
    {'name': 'John Doe', 'age': 24, 'grade': 85},
  ];


    late List<StudentModel> students = data.map((element){
      return StudentModel.fromMap(element);
    }).toList();

    void increment(){
      setState(() {
        if(count<10 || count == 0){
          count++;
        }
      });
    }

    void decrement(){
      setState(() {
        if(count>0){
          count--;
        }

      });
    }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text('JSON parsing Listview Builder: $count'),
          Expanded(
              child: ListView.builder(
               itemCount: students.length,
               itemBuilder: (context, index){
                 final student = students[index];
                return Card(
                  elevation: 12.0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20.0)),
                  child: ListTile(
                    title: Text(student.name),
                    subtitle: Text(student.age.toString()),
                    leading: Text('Grade: ${student.grade}'),
                  ),
                );
          })),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              FloatingActionButton(
                  child: Icon(Icons.add),
                  onPressed: (){
                    increment();
                  }),
              FloatingActionButton(
                  child: Icon(Icons.exposure_minus_1),
                  onPressed: (){
                    decrement();
                  }),
            ],
          ),

        ],
      ),
    );
  }
}
