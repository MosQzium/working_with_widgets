import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../post.dart';

class FutureBuilderJson extends StatefulWidget {
  const FutureBuilderJson({super.key});

  @override
  State<FutureBuilderJson> createState() => _FutureBuilderJsonState();
}

class _FutureBuilderJsonState extends State<FutureBuilderJson> {

  Future<List<Post>> fetchData() async {
    final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
    if(response.statusCode == 200){
      final content = jsonDecode(response.body);

      return (content as List).map((element) => Post.fromJson(element)
      ).toList();
    } else {
      throw Exception('Failed to load Post: ${response.statusCode}');
    }
  }


  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          ElevatedButton(onPressed: (){}, child: Text('delete')),
          SizedBox(height: 20.0),
          Expanded(
            child: FutureBuilder(
            future: fetchData(),
            builder: (context, snapshot){

              if(snapshot.connectionState == ConnectionState.waiting){
                return CircularProgressIndicator();
              }

              if(snapshot.hasError){
                return Center(child: Text('Error: ${snapshot.error}'));
              }

              final posts = snapshot.data!;

              return ListView.builder(
                itemCount: posts.length,
                  itemBuilder: (_, index){
                    final post = posts[index];
                return Card(
                  elevation: 12.0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
                  child: ListTile(
                    title: Column(
                      children: [
                        Column(
                          children: [
                            Text(post.title),
                          ],
                        ),
                        Divider(thickness: 3.0, color: Colors.red),
                      ],
                    ),
                    subtitle: Text(post.body),
                    trailing: Text(post.userId.toString()),
                  ),
                );
              });
            }),
          ),
        ],
      ),
    );
  }
}
