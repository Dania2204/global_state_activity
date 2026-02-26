import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import '../models/task.dart';

class AddTaskPage extends StatelessWidget {
  final TaskController controller = Get.find<TaskController>();

  final TextEditingController titleController = TextEditingController();
  final TextEditingController descController = TextEditingController();

  String priority = "Media";
  DateTime selectedDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nueva Tarea")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Título"),
            ),

            SizedBox(height: 15),

            TextField(
              controller: descController,
              decoration: InputDecoration(labelText: "Descripción"),
            ),

            SizedBox(height: 15),

            DropdownButtonFormField<String>(
              value: priority,
              items: ["Alta", "Media", "Baja"]
                  .map((e) => DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      ))
                  .toList(),
              onChanged: (value) {
                priority = value!;
              },
              decoration: InputDecoration(labelText: "Prioridad"),
            ),

            SizedBox(height: 25),

            ElevatedButton(
              onPressed: () {
                Task newTask = Task(
                  title: titleController.text,
                  description: descController.text,
                  priority: priority,
                  dueDate: selectedDate,
                  isCompleted: false,
                );

                controller.tasks.add(newTask);
                Get.back();
              },
              child: Text("Guardar"),
            )
          ],
        ),
      ),
    );
  }
}