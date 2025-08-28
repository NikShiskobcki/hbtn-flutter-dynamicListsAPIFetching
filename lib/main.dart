import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
   @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'User list',
      home: UserListScreen(),
    );
  }
}

Future<List<dynamic>> fetchUsers() async {
  final url = Uri.parse('https://jsonplaceholder.typicode.com/users');
  try{
    final response = await http.get(url);
    if(response.statusCode == 200){
      List<dynamic> users = jsonDecode(response.body);
      return users;
    }else{
      throw Exception('Failed to load');
    }
  }catch(e){
    throw Exception('Could not load');
  }
}

class UserListScreen extends StatefulWidget{
  @override
  _UserListScreenState createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen>{
  late Future<List<dynamic>> _usersFuture;

  @override
  void initState(){
    super.initState();
    _usersFuture = fetchUsers();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title:Text('User list')),
      body: FutureBuilder<List<dynamic>>(
        future: _usersFuture,
        builder: (context,snapshot){
          if (snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator());
         }else if (snapshot.hasError){
            return Center(child:Text('Error'));
             }else if (snapshot.hasData){
            final users=snapshot.data!;
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index){
                final user = users[index];
                return ListTile(
                  key: Key('userTile_${user['id']}'),
                  title:Text(user['name']),
                  subtitle:Text(user['email']),
                );
              },
            );
          }else{
            return Center(child: Text('No data found'));
          }
        }, 
      ),
    );
  }
}

    





