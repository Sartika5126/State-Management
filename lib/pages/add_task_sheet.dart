import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:praktikum_state_management/provider/task_data.dart';


class AddTaskSheet extends StatelessWidget {
  const AddTaskSheet({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    String newTaskTitle = '';

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text('Tambah Tugas', 
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, color: Colors.green),
          ),
          TextField(
            autofocus: true,
            textAlign: TextAlign.center,
            onChanged: (newText) {
              newTaskTitle = newText;
            },
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            child: const Text('Add'),
            onPressed: () {
              if (newTaskTitle.isNotEmpty) {
                // Menambahkan data via Provider
                Provider.of<TaskData>(context, listen: false).addTask(newTaskTitle);
                Navigator.pop(context); // Tutup modal
              }
            },
          ),
        ],
      ),
    );
  }
}
