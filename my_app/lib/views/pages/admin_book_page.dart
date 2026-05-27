import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_app/data/Notifiers.dart';

class AdminBookPage extends StatefulWidget {
  const AdminBookPage({super.key});

  @override
  State<AdminBookPage> createState() => _AdminBookPageState();
}

class _AdminBookPageState extends State<AdminBookPage> {
  final titleCtrl = TextEditingController();
  final authorCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final contentCtrl = TextEditingController();
  final bmiMinCtrl = TextEditingController();
  final bmiMaxCtrl = TextEditingController();

  bool isLoading = false;
  String message = "";
  List books = [];

  @override
  void initState() {
    super.initState();
    loadBooks();
  }

  Future<void> loadBooks() async {
    try {
      final res = await http.get(
        Uri.parse("http://127.0.0.1:5000/api/books/all"),
        headers: {
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
      );

      if (res.statusCode == 200) {
        setState(() {
          books = jsonDecode(res.body);
        });
      }
    } catch (_) {}
  }

  Future<void> addBook() async {
    setState(() {
      isLoading = true;
      message = "";
    });

    try {
      final response = await http.post(
        Uri.parse("http://127.0.0.1:5000/api/books"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
        body: jsonEncode({
          "title": titleCtrl.text.trim(),
          "author": authorCtrl.text.trim(),
          "description": descCtrl.text.trim(),
          "content": contentCtrl.text.trim(),
          "bmiMin": double.tryParse(bmiMinCtrl.text) ?? 0,
          "bmiMax": double.tryParse(bmiMaxCtrl.text) ?? 0,
        }),
      );

      if (response.statusCode == 201) {
        setState(() {
          message = "✅ Thêm sách thành công";
        });

        titleCtrl.clear();
        authorCtrl.clear();
        descCtrl.clear();
        contentCtrl.clear();
        bmiMinCtrl.clear();
        bmiMaxCtrl.clear();

        loadBooks();
      } else {
        setState(() {
          message = "❌ Lỗi: ${response.body}";
        });
      }
    } catch (e) {
      setState(() {
        message = "❌ Lỗi kết nối backend: $e";
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  Future<void> deleteBook(String id) async {
    try {
      final res = await http.delete(
        Uri.parse("http://127.0.0.1:5000/api/books/$id"),
        headers: {
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
      );

      if (res.statusCode == 200) {
        setState(() {
          message = "✅ Đã xóa sách";
        });
        loadBooks();
      } else {
        setState(() {
          message = "❌ Xóa thất bại: ${res.body}";
        });
      }
    } catch (e) {
      setState(() {
        message = "❌ Lỗi xóa sách: $e";
      });
    }
  }

  void confirmDeleteBook(String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Xác nhận xóa"),
        content: const Text("Bạn có chắc muốn xóa sách/bài đọc này không?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Hủy"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              deleteBook(id);
            },
            child: const Text("Xóa"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    titleCtrl.dispose();
    authorCtrl.dispose();
    descCtrl.dispose();
    contentCtrl.dispose();
    bmiMinCtrl.dispose();
    bmiMaxCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Container(
          width: 600,
          padding: const EdgeInsets.all(24),
          margin: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Admin - Quản lý sách theo BMI",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: "Tiêu đề sách / bài đọc",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: authorCtrl,
                decoration: const InputDecoration(
                  labelText: "Tác giả",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: descCtrl,
                decoration: const InputDecoration(
                  labelText: "Mô tả ngắn",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextField(
                controller: contentCtrl,
                maxLines: 5,
                decoration: const InputDecoration(
                  labelText: "Nội dung chi tiết",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: bmiMinCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "BMI từ",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: bmiMaxCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "BMI đến",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : addBook,
                  child: Text(isLoading ? "Đang lưu..." : "Lưu sách"),
                ),
              ),

              const SizedBox(height: 12),

              if (message.isNotEmpty)
                Text(
                  message,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 12),

              const Text(
                "Danh sách sách / bài đọc",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              if (books.isEmpty)
                const Text("Chưa có sách nào")
              else
                ...books.map((book) {
                  return Card(
                    child: ListTile(
                      title: Text(book["title"] ?? ""),
                      subtitle: Text(
                        "BMI: ${book["bmiMin"]} - ${book["bmiMax"]}\n${book["description"] ?? ""}",
                      ),
                      isThreeLine: true,
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => confirmDeleteBook(book["_id"]),
                      ),
                    ),
                  );
                }).toList(),
            ],
          ),
        ),
      ),
    );
  }
}