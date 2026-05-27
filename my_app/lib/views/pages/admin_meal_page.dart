import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_app/data/Notifiers.dart';

class AdminMealPage extends StatefulWidget {
  const AdminMealPage({super.key});

  @override
  State<AdminMealPage> createState() => _AdminMealPageState();
}

class _AdminMealPageState extends State<AdminMealPage> {
  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final bmiMinCtrl = TextEditingController();
  final bmiMaxCtrl = TextEditingController();

  String message = "";
  bool isLoading = false;
  List meals = [];

  @override
  void initState() {
    super.initState();
    loadMeals();
  }

  Future<void> loadMeals() async {
    try {
      final res = await http.get(
        Uri.parse("http://127.0.0.1:5000/api/meals/all"),
        headers: {
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
      );

      if (res.statusCode == 200) {
        setState(() {
          meals = jsonDecode(res.body);
        });
      }
    } catch (_) {}
  }

  Future<void> addMeal() async {
    setState(() {
      isLoading = true;
      message = "";
    });

    try {
      final res = await http.post(
        Uri.parse("http://127.0.0.1:5000/api/meals"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
        body: jsonEncode({
          "name": nameCtrl.text.trim(),
          "description": descCtrl.text.trim(),
          "bmiMin": double.tryParse(bmiMinCtrl.text) ?? 0,
          "bmiMax": double.tryParse(bmiMaxCtrl.text) ?? 0,
        }),
      );

      if (res.statusCode == 201) {
        setState(() {
          message = "✅ Thêm món thành công";
        });

        nameCtrl.clear();
        descCtrl.clear();
        bmiMinCtrl.clear();
        bmiMaxCtrl.clear();

        loadMeals();
      } else {
        setState(() {
          message = "❌ Lỗi: ${res.body}";
        });
      }
    } catch (e) {
      setState(() {
        message = "❌ Lỗi kết nối server: $e";
      });
    }

    setState(() {
      isLoading = false;
    });
  }

  Future<void> deleteMeal(String id) async {
    try {
      final res = await http.delete(
        Uri.parse("http://127.0.0.1:5000/api/meals/$id"),
        headers: {
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
      );

      if (res.statusCode == 200) {
        setState(() {
          message = "✅ Đã xóa món";
        });
        loadMeals();
      } else {
        setState(() {
          message = "❌ Xóa thất bại: ${res.body}";
        });
      }
    } catch (e) {
      setState(() {
        message = "❌ Lỗi xóa món: $e";
      });
    }
  }

  void confirmDeleteMeal(String id) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Xác nhận xóa"),
        content: const Text("Bạn có chắc muốn xóa món ăn này không?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Hủy"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              deleteMeal(id);
            },
            child: const Text("Xóa"),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    descCtrl.dispose();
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
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Admin - Quản lý thực đơn",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: "Tên món",
                  border: OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 12),

              TextField(
                controller: descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: "Mô tả",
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
                  const SizedBox(width: 10),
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
                  onPressed: isLoading ? null : addMeal,
                  child: Text(isLoading ? "Đang lưu..." : "Lưu món"),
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
                "Danh sách món ăn",
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 8),

              if (meals.isEmpty)
                const Text("Chưa có món nào")
              else
                ...meals.map((meal) {
                  return Card(
                    child: ListTile(
                      title: Text(meal["name"] ?? ""),
                      subtitle: Text(
                        "BMI: ${meal["bmiMin"]} - ${meal["bmiMax"]}\n${meal["description"] ?? ""}",
                      ),
                      isThreeLine: true,
                      trailing: IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () => confirmDeleteMeal(meal["_id"]),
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