import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/task_controller.dart';
import '../models/task.dart';

class EditTaskPage extends StatefulWidget {
  final Task task;

  EditTaskPage({required this.task});

  @override
  State<EditTaskPage> createState() => _EditTaskPageState();
}

class _EditTaskPageState extends State<EditTaskPage> {
  late TextEditingController titleController;
  late TextEditingController descController;
  late String priority;

  final TaskController controller = Get.find<TaskController>();

  @override
  void initState() {
    super.initState();
    titleController = TextEditingController(text: widget.task.title);
    descController = TextEditingController(text: widget.task.description);
    priority = widget.task.priority;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Editar Tarea")),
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
                setState(() {
                  priority = value!;
                });
              },
              decoration: InputDecoration(labelText: "Prioridad"),
            ),
            SizedBox(height: 25),
            ElevatedButton(
              onPressed: () {
                Task updatedTask = Task(
                  title: titleController.text,
                  description: descController.text,
                  priority: priority,
                  dueDate: widget.task.dueDate,
                  isCompleted: widget.task.isCompleted,
                );

                controller.updateTask(widget.task, updatedTask);
                Get.back();
              },
              child: Text("Guardar Cambios"),
            )
          ],
        ),
      ),
    );
  }
}