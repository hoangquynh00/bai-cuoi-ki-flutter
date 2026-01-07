import 'package:flutter/material.dart';
import 'package:my_app/views/pages/dangki_page.dart';
import 'package:my_app/views/pages/dangnhap_page.dart';

class ChaomungPage extends StatelessWidget {
  const ChaomungPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8F7),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Ứng dụng sức khỏe ăn chay",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFF263238),
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: const [
                  _WellnessCard(
                    bgColor: Color(0xFFEAF4F1),
                    title: "🌿 THÂN",
                    desc:
                        "Chăm sóc cơ thể bằng dinh dưỡng lành mạnh và thói quen tốt mỗi ngày.",
                    asset: 'assets/images/salad.png',
                  ),
                  _WellnessCard(
                    bgColor: Color(0xFFF3F0EA),
                    title: "🧘 TÂM",
                    desc:
                        "Giữ tâm hồn bình an bằng hơi thở sâu và sự trân trọng bản thân.",
                    asset: 'assets/images/meditation.png',
                  ),
                  _WellnessCard(
                    bgColor: Color(0xFFEDEFF1),
                    title: "✨ TRÍ",
                    desc:
                        "Nuôi dưỡng trí tuệ bằng việc học hỏi và mở rộng góc nhìn sống.",
                    asset: 'assets/images/reading.png',
                  ),
                ],
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5A7F71),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const DangnhapPage()),
                    );
                  },
                  child: const Text(
                    "🗝️ Đăng nhập tài khoản",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const DangkiPage()),
                  );
                },
                child: const Text(
                  "Chưa có tài khoản? Đăng ký tại đây",
                  style: TextStyle(
                    color: Color(0xFF607D8B),
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class _WellnessCard extends StatelessWidget {
  final Color bgColor;
  final String title;
  final String desc;
  final String asset;

  const _WellnessCard({
    required this.bgColor,
    required this.title,
    required this.desc,
    required this.asset,
  });

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;

    return SizedBox(
      width: width < 600 ? width : (width - 64) / 3,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(asset, height: 70),
            const SizedBox(height: 14),
            Text(
              title,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF263238),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              desc,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13.5,
                height: 1.4,
                color: Color(0xFF546E7A),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
