import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'docbao_detail_page.dart';

class DocbaoPage extends StatefulWidget {
  const DocbaoPage({super.key});

  @override
  State<DocbaoPage> createState() => _DocbaoPageState();
}

class _DocbaoPageState extends State<DocbaoPage> {
  final heightCtrl = TextEditingController();
  final weightCtrl = TextEditingController();

  double? bmi;
  bool isLoading = false;
  String message = "";
  List books = [];

  Future<void> loadBooks() async {
    final double h = double.tryParse(heightCtrl.text) ?? 0;
    final double w = double.tryParse(weightCtrl.text) ?? 0;

    if (h <= 0 || w <= 0) {
      setState(() {
        message = "Vui lòng nhập chiều cao và cân nặng hợp lệ.";
      });
      return;
    }

    final hMeter = h / 100;
    final kq = w / (hMeter * hMeter);

    setState(() {
      bmi = kq;
      isLoading = true;
      message = "";
      books = [];
    });

    try {
      final url = Uri.parse("http://localhost:5000/api/books?bmi=$kq");
      final res = await http.get(url);

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        setState(() {
          books = data;
          if (books.isEmpty) {
            message = "Chưa có sách/bài đọc phù hợp với BMI này.";
          }
        });
      } else {
        setState(() {
          message = "Không lấy được dữ liệu sách.";
        });
      }
    } catch (e) {
      setState(() {
        message = "Lỗi kết nối backend: $e";
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void dispose() {
    heightCtrl.dispose();
    weightCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              const Text(
                "📚 Gợi ý đọc sách theo BMI",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: heightCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Chiều cao (cm)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: weightCtrl,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: "Cân nặng (kg)",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : loadBooks,
                  child: Text(isLoading ? "Đang tải..." : "Tính BMI & gợi ý sách"),
                ),
              ),
              if (bmi != null) ...[
                const SizedBox(height: 12),
                Text(
                  "BMI của bạn: ${bmi!.toStringAsFixed(1)}",
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ],
          ),
        ),

        if (message.isNotEmpty)
          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(message),
          ),

        ...books.map((book) {
          return _item(
            context,
            title: book["title"] ?? "",
            subtitle: book["description"] ?? "",
            content: book["content"] ?? book["description"] ?? "",
          );
        }).toList(),
      ],
    );
  }

  Widget _item(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String content,
  }) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.article),
          title: Text(title),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.menu_book),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DocbaoDetailPage(
                  title: title,
                  content: content,
                ),
              ),
            );
          },
        ),
        const Divider(),
      ],
    );
  }
}