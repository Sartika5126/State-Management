import 'package:flutter/material.dart';
import 'package:praktikum_state_management/pages/add_task_sheet.dart';
import 'package:provider/provider.dart';
import 'package:praktikum_state_management/provider/task_data.dart';

class TaskScreen extends StatelessWidget {
  const TaskScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'To-DO Task Sartika (${Provider.of<TaskData>(context).taskCount})',
        ),
      ),
      body: Consumer<TaskData>(

        builder: (context, taskData, child) {
          return ListView.builder(
            itemCount: taskData.taskCount,
            itemBuilder: (context, index) {
              final task = taskData.tasks[index]; 
              return CheckboxListTile( // Menambahkan tampilan CheckboxListTile
                controlAffinity: ListTileControlAffinity.leading,
                title: Text(
                  task.name,
                  style: TextStyle(
                    decoration: task.isDone ? TextDecoration.lineThrough : null,
                    color: task.isDone ? Colors.grey : Colors.black,
                  ),
                ),
                value: task.isDone,
                onChanged: (newValue) {
                  // Memanggil fungsi toggle yang kita buat di langkah 1
                  taskData.toggleTask(index);
                },
                secondary: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    taskData.deleteTask(index);
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) => const AddTaskSheet(),
          );
        },
      ),
    );
  }
}
