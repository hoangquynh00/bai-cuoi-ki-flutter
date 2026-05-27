import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ThucdonPage extends StatefulWidget {
  const ThucdonPage({super.key});

  @override
  State<ThucdonPage> createState() => _ThucdonPageState();
}

class _ThucdonPageState extends State<ThucdonPage> {
  final TextEditingController heightCtrl = TextEditingController();
  final TextEditingController weightCtrl = TextEditingController();

  double? bmi;
  String goiY = "";
  bool isLoading = false;

  Future<void> tinhBMI() async {
    final double h = double.tryParse(heightCtrl.text) ?? 0;
    final double w = double.tryParse(weightCtrl.text) ?? 0;

    if (h <= 0 || w <= 0) return;

    final double hMeter = h / 100;
    final double kq = w / (hMeter * hMeter);

    setState(() {
      bmi = kq;
      isLoading = true;
      goiY = "";
    });

    try {
      final url = Uri.parse("http://localhost:5000/api/meals?bmi=$kq");

      final response = await http.get(url);

      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);

        if (data.isEmpty) {
          goiY = "Chưa có thực đơn phù hợp với BMI này.";
        } else {
          goiY = data.map((meal) {
            return """
• ${meal["name"] ?? ""}
${meal["description"] ?? ""}
""";
          }).join("\n");
        }
      } else {
        goiY = "Không lấy được thực đơn từ server.";
      }
    } catch (e) {
      goiY = "Lỗi kết nối backend: $e";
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
    return SingleChildScrollView(
      child: Center(
        child: Container(
          width: 500,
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
                "🥗 Thực đơn ăn chay theo BMI",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 16),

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

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isLoading ? null : tinhBMI,
                  child: Text(
                    isLoading
                        ? "Đang tải thực đơn..."
                        : "Tính BMI & gợi ý thực đơn",
                  ),
                ),
              ),

              const SizedBox(height: 20),

              if (bmi != null) ...[
                Text(
                  "BMI của bạn: ${bmi!.toStringAsFixed(1)}",
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(goiY),
              ],
            ],
          ),
        ),
      ),
    );
  }
}