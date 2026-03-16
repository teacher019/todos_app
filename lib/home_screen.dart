import 'package:flutter/material.dart';
import 'package:todos_app/add_new_todo_screen.dart';
import 'package:todos_app/todo.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Todo> todolist = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.blue[300],
        title: Text('Todo List',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: todolist.length,
          itemBuilder: (context, index){
          Todo todo = todolist[index];
          return ListTile(
            title: Text('todo.title',
              style: TextStyle(
              fontSize: 18,

            ),),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('todo.description', style: TextStyle(
                  fontSize: 18,
                ),),
                Text('Create date: ${'todo.createdDate'}', style: TextStyle(
                  fontSize: 18,
                ),),
              ],
            ),
            trailing: Text('todo.status', style: TextStyle(
              fontSize: 18
            ),),
          );
          }),
      floatingActionButton: FloatingActionButton(
          onPressed: (){
            //Todo todo = Todo(id: 1,
            //  title: 'Demo title',
            // description: 'Description',
            // status: 'Pending',
            //  createdDate: DateTime.now(),);
            //todolist.add(todo);
            //setState(() {});
            Navigator.push(context,MaterialPageRoute(builder: (context) {
              return AddNewTodoScreen();
            }) );
          },
        child: Icon(Icons.add),
      ),
    );
  }
}
