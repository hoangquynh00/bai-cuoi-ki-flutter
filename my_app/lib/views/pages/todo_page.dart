import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_app/data/Notifiers.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController todoCtrl = TextEditingController();
  List notes = [];
  bool isLoading = true;
  String message = "";

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    try {
      final res = await http.get(
        Uri.parse("http://127.0.0.1:5000/api/notes"),
        headers: {
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
      );

      if (res.statusCode == 200) {
        setState(() {
          notes = jsonDecode(res.body);
          isLoading = false;
        });
      } else {
        setState(() {
          message = "Không lấy được ghi chú";
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        message = "Lỗi kết nối server: $e";
        isLoading = false;
      });
    }
  }

  Future<void> addTodo() async {
    if (todoCtrl.text.trim().isEmpty) return;

    try {
      final res = await http.post(
        Uri.parse("http://127.0.0.1:5000/api/notes"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
        body: jsonEncode({
          "text": todoCtrl.text.trim(),
        }),
      );

      if (res.statusCode == 201) {
        todoCtrl.clear();
        loadNotes();
      }
    } catch (e) {
      setState(() {
        message = "Lỗi thêm ghi chú: $e";
      });
    }
  }

  Future<void> deleteTodo(String id) async {
    try {
      await http.delete(
        Uri.parse("http://127.0.0.1:5000/api/notes/$id"),
        headers: {
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
      );

      loadNotes();
    } catch (e) {
      setState(() {
        message = "Lỗi xóa ghi chú: $e";
      });
    }
  }

  void editTodo(int index) {
    final note = notes[index];
    final editCtrl = TextEditingController(text: note["text"] ?? "");

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Sửa ghi chú"),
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
            onPressed: () async {
              if (editCtrl.text.trim().isEmpty) return;

              await http.put(
                Uri.parse("http://127.0.0.1:5000/api/notes/${note["_id"]}"),
                headers: {
                  "Content-Type": "application/json",
                  "Authorization": "Bearer ${authTokenNotifier.value}",
                },
                body: jsonEncode({
                  "text": editCtrl.text.trim(),
                }),
              );

              Navigator.pop(context);
              loadNotes();
            },
            child: const Text("Lưu"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ghi chú"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: todoCtrl,
                    decoration: const InputDecoration(
                      hintText: "Nhập ghi chú...",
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

          if (message.isNotEmpty)
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text(message),
            ),

          Expanded(
            child: notes.isEmpty
                ? const Center(
                    child: Text("Chưa có ghi chú nào"),
                  )
                : ListView.builder(
                    itemCount: notes.length,
                    itemBuilder: (context, index) {
                      final note = notes[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        child: ListTile(
                          title: Text(note["text"] ?? ""),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit),
                                onPressed: () => editTodo(index),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete),
                                onPressed: () => deleteTodo(note["_id"]),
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