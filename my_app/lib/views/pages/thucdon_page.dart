import 'package:flutter/material.dart';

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

  void tinhBMI() {
    final double h = double.tryParse(heightCtrl.text) ?? 0;
    final double w = double.tryParse(weightCtrl.text) ?? 0;

    if (h <= 0 || w <= 0) return;

    final double hMeter = h / 100;
    final double kq = w / (hMeter * hMeter);

    String menu = "";

    if (kq < 18.5) {
      menu = """
Bạn gầy – nên tăng cân lành mạnh 🌱
• Cháo yến mạch + sữa hạt
• Cơm gạo lứt + đậu hũ kho
• Sinh tố chuối + bơ + sữa đậu nành
""";
    } else if (kq < 25) {
      menu = """
Cân nặng lý tưởng 💚
• Cơm gạo lứt + rau luộc + nấm
• Salad đậu gà / đậu lăng
• Canh rong biển / canh rau củ
""";
    } else {
      menu = """
Thừa cân – nên ăn nhẹ 🍀
• Salad rau xanh + trái cây ít ngọt
• Canh rau củ thanh đạm
• Đậu hũ hấp / luộc
""";
    }

    setState(() {
      bmi = kq;
      goiY = menu;
    });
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
                  onPressed: tinhBMI,
                  child: const Text("Tính BMI & gợi ý thực đơn"),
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
