import 'package:flutter/material.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final categoryController = TextEditingController();
  final taskController = TextEditingController();
  final List<String> todoList = <String>[
    'Buy popcorn',
    'Watch a movie with friends',
    'Review movie notes',
  ];

  void addTask() {
    if (taskController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cannot add empty task!')),
      );
    } else {
      setState(() {
        todoList.add(taskController.text.trim());
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Task added!')),
      );
      taskController.clear();
    }
  }

  @override
  void dispose() {
    taskController.dispose();
    categoryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            width: 500,
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                ClipOval(
                  child: Image.asset(
                    'assets/images/logoAdil.jpg',
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'My Todo List',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(height: 35),
                TextField(
                  controller: categoryController,
                  decoration: InputDecoration(
                    labelText: 'Category',
                    prefixIcon: const Icon(Icons.category),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.blue),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: taskController,
                  decoration: InputDecoration(
                    labelText: 'Task',
                    prefixIcon: const Icon(Icons.task),
                    suffixIcon: IconButton(
                      icon: const Icon(
                        Icons.add,
                        color: Colors.blueGrey,
                        size: 20,
                      ),
                      onPressed: addTask,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.blue),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                ...todoList.map(
                  (task) => Card(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: const Icon(Icons.check_circle_outline, color: Colors.blue),
                      title: Text(task),
                      trailing: IconButton(
                        icon: const Icon(
                          Icons.clear,
                          color: Colors.blueGrey,
                          size: 20,
                        ),
                        onPressed: () {
                          setState(() {
                            todoList.remove(task);
                          });
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
