import 'package:flutter/material.dart';
import 'package:flutter_forms/models/todo.dart';
import 'package:flutter_forms/todo_list.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  final _formGlobalKey = GlobalKey<FormState>();

  var _selectedPriority = Priority.low;

  final List<Todo> todos = [
    const Todo(
      title: 'Buy milk',
      description: 'There is no milk left in the fridge!',
      priority: Priority.high,
    ),
    const Todo(
      title: 'Make the bed',
      description: 'Keep things tidy please..',
      priority: Priority.low,
    ),
    const Todo(
      title: 'Pay bills',
      description: 'The gas bill needs paying ASAP.',
      priority: Priority.urgent,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
        centerTitle: true,
        backgroundColor: Colors.grey[200],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(child: TodoList(todos: todos)),

            // form stuff below here
            //Form Widget
            Form(
              key: _formGlobalKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [

                  //title
                  TextFormField(
                    maxLength: 20,
                    decoration: const InputDecoration(
                      label: Text('Todo Title'),
                    ),
                    validator: (value){
                      if (value == null || value.isEmpty) {
                        return 'You must enter a value for title';
                      } 
                      return null;
                    },
                  ),

                  //description
                  TextFormField(
                    maxLength: 50,
                    decoration: const InputDecoration(
                      label: Text('Description'),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty || value.length < 5) {
                        return 'You must enter a description at leas 5 chars long';
                      }
                      return null;
                    },
                  ),

                  //priority
                  DropdownButtonFormField(
                    initialValue: _selectedPriority,
                    decoration: const InputDecoration(
                      label: Text('Priority'),
                    ),
                    items: Priority.values.map((p){
                      return DropdownMenuItem(
                        value: p,
                        child: Text(p.title),
                      );
                    }).toList(),
                    onChanged:(value){
                      setState(() {
                        _selectedPriority = value!;
                      });
                    }
                    ),

                  //submit buttom
                  const SizedBox(height: 20,),
                  FilledButton(onPressed: (){
                    _formGlobalKey.currentState!.validate();
                  }, 
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4)
                    )
                    ),
                  child: const Text('Add'),
                  ),
                ],
              )
              )

          ],
        ),
      ),
    );
  }
}
