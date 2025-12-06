// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:to_do_app/utils/todo_list.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _controller = TextEditingController();
  
  // Ensure you are using DateTime objects here!
  List<List<dynamic>> toDoList = [
    ['Learn flutter', false, DateTime.now()], 
    ['Drink coffee', false, DateTime.now().subtract(Duration(days: 1))],
  ];

  void checkBoxChanged(bool? value, int index) {
    setState(() {
      toDoList[index][1] = !toDoList[index][1];
    });
  }

  void saveNewTask() {
    if (_controller.text.isNotEmpty) { 
      setState(() {
        toDoList.add([_controller.text, false, DateTime.now()]);
        _controller.clear(); 
      });
    }
  }

  void deleteTask(int index) {
    setState(() {
      toDoList.removeAt(index);
    });
  }

  String getSmartDate(DateTime taskTime) {
    DateTime now = DateTime.now();
    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime taskDate = DateTime(taskTime.year, taskTime.month, taskTime.day);
    String timeString = "${taskTime.hour}:${taskTime.minute.toString().padLeft(2, '0')}";

    if (taskDate == today) {
      return "Today at $timeString";
    } else if (today.difference(taskDate).inDays == 1) {
      return "Yesterday at $timeString";
    } else {
      return "${taskTime.day}/${taskTime.month}/${taskTime.year}";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade100,
      appBar: AppBar(
        title: const Text("My To Do's"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 80), 
            child: ListView.builder(
              itemCount: toDoList.length,
              itemBuilder: (BuildContext context, int index) {
                return TodoList(
                  taskName: toDoList[index][0],
                  taskCompleted: toDoList[index][1],
                  createdAt: getSmartDate(toDoList[index][2]), 
                  onChanged: (value) => checkBoxChanged(value, index),
                  
                  // This ONE function now works for both Slide AND Button
                  deleteFunction: (context) => deleteTask(index), 
                );
              },
            ),
          ),
          // ... (Rest of your TextField code remains the same)
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(
                    bottom: 20,
                    right: 20,
                    left: 20,
                  ),
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (value) => saveNewTask(),
                    decoration: InputDecoration(
                      hintText: 'Add new to-do items',
                      filled: true,
                      fillColor: Colors.deepPurple.shade200,
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.deepPurple,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(
                          color: Colors.white,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 20, right: 20),
                child: FloatingActionButton(
                  onPressed: saveNewTask,
                  child: const Icon(Icons.add),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}