import 'package:flutter/material.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController todoCtrl = TextEditingController();
  final List<String> todos = [];

  // ================= THÊM =================
  void addTodo() {
    if (todoCtrl.text.trim().isEmpty) return;

    setState(() {
      todos.add(todoCtrl.text.trim());
      todoCtrl.clear();
    });
  }

  // ================= XÓA =================
  void deleteTodo(int index) {
    setState(() {
      todos.removeAt(index);
    });
  }

  // ================= SỬA =================
  void editTodo(int index) {
    final editCtrl = TextEditingController(text: todos[index]);

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Sửa công việc"),
        content: TextField(
          controller: editCtrl,
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Hủy"),
          ),
          ElevatedButton(
            onPressed: () {
              if (editCtrl.text.trim().isEmpty) return;
              setState(() {
                todos[index] = editCtrl.text.trim();
              });
              Navigator.pop(context);
            },
            child: const Text("Lưu"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("To-Do List"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ====== INPUT ======
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: todoCtrl,
                    decoration: const InputDecoration(
                      hintText: "Nhập công việc...",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: addTodo,
                  child: const Text("Thêm"),
                ),
              ],
            ),
          ),

          // ====== LIST ======
          Expanded(
            child: todos.isEmpty
                ? const Center(
                    child: Text("Chưa có công việc nào"),
                  )
                : ListView.builder(
                    itemCount: todos.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: ListTile(
                          title: Text(todos[index]),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () => editTodo(index),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () => deleteTodo(index),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
