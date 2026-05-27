import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_app/data/Notifiers.dart';

class UongnuocPage extends StatefulWidget {
  const UongnuocPage({super.key});

  @override
  State<UongnuocPage> createState() => _UongnuocPageState();
}

class _UongnuocPageState extends State<UongnuocPage> {
  List<bool> daUong = List.generate(8, (_) => false);
  bool isLoading = true;
  String message = "";

  @override
  void initState() {
    super.initState();
    loadTodayWater();
  }

  Future<void> loadTodayWater() async {
    try {
      final res = await http.get(
        Uri.parse("http://127.0.0.1:5000/api/waters/today"),
        headers: {
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final cups = data["cups"] as List;

        setState(() {
          daUong = cups.map((e) => e == true).toList();
          isLoading = false;
        });
      } else {
        setState(() {
          message = "Không lấy được dữ liệu uống nước";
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

  Future<void> saveTodayWater() async {
    try {
      await http.put(
        Uri.parse("http://127.0.0.1:5000/api/waters/today"),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer ${authTokenNotifier.value}",
        },
        body: jsonEncode({
          "cups": daUong,
        }),
      );
    } catch (e) {
      setState(() {
        message = "Lỗi lưu dữ liệu: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "💧 Theo dõi uống nước",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Mỗi cốc ~ 250ml. Nhấn để đánh dấu đã uống.",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 20),

            if (message.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(message),
              ),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: daUong.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final checked = daUong[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      daUong[index] = !daUong[index];
                    });
                    saveTodayWater();
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: checked
                          ? Colors.lightBlue.shade100
                          : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: checked ? Colors.blue : Colors.grey.shade400,
                      ),
                    ),
                    child: Icon(
                      checked ? Icons.check_circle : Icons.local_drink,
                      size: 36,
                      color: checked ? Colors.blue : Colors.grey,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            Text(
              "Đã uống: ${daUong.where((e) => e).length} / ${daUong.length} cốc",
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}