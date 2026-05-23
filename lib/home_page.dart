import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'firebase_service.dart';

/// The Home Page displays the list of tasks and allows users to add/delete/update tasks.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FirebaseService _firebaseService = FirebaseService();
  final TextEditingController _taskController = TextEditingController();

  /// Shows a dialog to input a new task title.
  void _showAddTaskDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add New Task'),
          content: TextField(
            controller: _taskController,
            decoration: const InputDecoration(hintText: 'Enter task title'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                if (_taskController.text.isNotEmpty) {
                  // We store the title before clearing the controller.
                  String title = _taskController.text;
                  _taskController.clear();

                  // Close the dialog first.
                  Navigator.pop(context);

                  // Then add the task to Firestore.
                  await _firebaseService.addTask(title);
                }
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Todo List'),
        actions: [
          // Logout button in the AppBar.
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _firebaseService.signOut();
            },
          ),
        ],
      ),
      // StreamBuilder listens to real-time updates from Firestore.
      // Every time the data in Firestore changes, StreamBuilder rebuilds its content.
      body: StreamBuilder<QuerySnapshot>(
        stream: _firebaseService.getTasks(),
        builder: (context, snapshot) {
          // 1. Check if there is an error.
          if (snapshot.hasError) {
            return const Center(child: Text('Something went wrong'));
          }

          // 2. Check if the data is still loading.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // 3. Check if there are no tasks.
          if (snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No tasks yet. Add one!'));
          }

          // 4. If we have data, display it in a ListView.
          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              // Get the document (task) at the current index.
              DocumentSnapshot document = snapshot.data!.docs[index];
              Map<String, dynamic> data = document.data()! as Map<String, dynamic>;
              String docId = document.id;

              return ListTile(
                leading: Checkbox(
                  value: data['completed'] ?? false,
                  onChanged: (bool? value) {
                    // Update task status in Firestore.
                    _firebaseService.toggleTaskStatus(docId, data['completed'] ?? false);
                  },
                ),
                title: Text(
                  data['title'],
                  style: TextStyle(
                    // If task is completed, show a line through the text.
                    decoration: data['completed'] == true
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    // Delete task from Firestore.
                    _firebaseService.deleteTask(docId);
                  },
                ),
              );
            },
          );
        },
      ),
      // FloatingActionButton to trigger the Add Task dialog.
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddTaskDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
