import 'dart:async';
import 'package:flutter/material.dart';

class TheducPage extends StatefulWidget {
  const TheducPage({super.key});

  @override
  State<TheducPage> createState() => _TheducPageState();
}

class _TheducPageState extends State<TheducPage> {
  Timer? _timer;
  bool _running = false;

  int total = 5 * 60;      // tổng giây
  int remain = 5 * 60;     // còn lại

  String fmt(int s) {
    if (s < 0) s = 0;
    final m = (s ~/ 60).toString().padLeft(2, '0');
    final ss = (s % 60).toString().padLeft(2, '0');
    return "$m:$ss";
  }

  void start() {
    if (_running) return;
    setState(() => _running = true);

    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;

      if (remain <= 0) {
        _timer?.cancel();
        setState(() => _running = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Hoàn thành!")),
        );
        return;
      }
      setState(() => remain--);
    });
  }

  void pause() {
    _timer?.cancel();
    setState(() => _running = false);
  }

  void reset() {
    _timer?.cancel();
    setState(() {
      _running = false;
      remain = total;
    });
  }

  void setWorkout(int minutes) {
    final sec = minutes * 60;
    total = sec <= 0 ? 60 : sec; // tránh 0
    remain = total;
    pause();
    start();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Container(
          width: 800,
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 16,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Thể dục",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF263238),
                ),
              ),
              const SizedBox(height: 12),

              // Khung đếm giờ
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F6F4),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE0E7E4)),
                ),
                child: Center(
                  child: Text(
                    fmt(remain),
                    style: const TextStyle(
                      fontSize: 44,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF263238),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // Nút điều khiển
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: start,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF5A7F71),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(_running ? "Đang chạy..." : "Start"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: pause,
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text("Pause"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: reset,
                      style: OutlinedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: const Text("Reset"),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),
              const Text(
                "Bài hướng dẫn",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF263238),
                ),
              ),
              const SizedBox(height: 10),

              // 3 bài hướng dẫn (tối giản)
              _item(
                title: "🧘 Thiền 5 phút",
                desc: "Hít sâu – thở chậm, thư giãn vai gáy.",
                onTap: () => setWorkout(5),
              ),
              const SizedBox(height: 10),
              _item(
                title: "🏃 Chạy bộ 15 phút",
                desc: "Khởi động nhẹ, chạy chậm, thả lỏng.",
                onTap: () => setWorkout(15),
              ),
              const SizedBox(height: 10),
              _item(
                title: "🤸 Vận động nhẹ 10 phút",
                desc: "Giãn cơ, xoay khớp, vươn người.",
                onTap: () => setWorkout(10),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item({
    required String title,
    required String desc,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFF2F6F4),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE0E7E4)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF263238),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    desc,
                    style: const TextStyle(
                      fontSize: 13.5,
                      color: Color(0xFF455A64),
                      height: 1.3,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            const Icon(Icons.play_circle_fill, color: Color(0xFF5A7F71)),
          ],
        ),
      ),
    );
  }
}
