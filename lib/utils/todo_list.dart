import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class TodoList extends StatelessWidget {
  const TodoList({
    super.key, 
    required this.taskName,
    required this.taskCompleted,
    required this.createdAt,
    required this.onChanged,
    required this.deleteFunction, // We use this ONE function for both
  });

  final String taskName;
  final bool taskCompleted;
  final String createdAt;
  final Function(bool?)? onChanged;
  final Function(BuildContext)? deleteFunction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 20,
        left: 20,
        right: 20,
        bottom: 0,
      ),
      child: Slidable(
        // 1. Configure the slide from the right side
        endActionPane: ActionPane(
          motion: const StretchMotion(),
          children: [
            SlidableAction(
              onPressed: deleteFunction, // <--- Connected existing function here
              icon: Icons.delete,
              backgroundColor: Colors.white, // nice red color
              borderRadius: BorderRadius.circular(15), // match your card corners
            ),
          ],
        ),
        
        // 2. The Main Card
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.deepPurple, 
            borderRadius: BorderRadius.circular(15),
          ),
          child: Row(
            children: [
              Checkbox(
                value: taskCompleted, 
                onChanged: onChanged,
                checkColor: Colors.black,
                activeColor: Colors.white,
                side: const BorderSide(
                  color: Colors.white,
                ),
              ),
              
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      taskName,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        decoration: taskCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                        decorationColor: Colors.white,
                        decorationThickness: 2,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      createdAt,
                      style: TextStyle(
                        color: Colors.deepPurple.shade100,
                        fontSize: 12,
                        decoration: taskCompleted
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                         decorationColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
        
              // We keep this button too, just in case they don't want to slide
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.white),
                onPressed: () {
                   if (deleteFunction != null) {
                     deleteFunction!(context);
                   }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}