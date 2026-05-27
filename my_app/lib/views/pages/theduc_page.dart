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

  final TextEditingController minuteCtrl = TextEditingController();

  int total = 5 * 60;
  int remain = 5 * 60;
  String workoutName = "Bài tập tự chọn";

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
          SnackBar(content: Text("Hoàn thành $workoutName!")),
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

  void setCustomWorkout() {
    final minutes = int.tryParse(minuteCtrl.text.trim()) ?? 0;

    if (minutes <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Vui lòng nhập số phút hợp lệ")),
      );
      return;
    }

    _timer?.cancel();

    setState(() {
      workoutName = "Bài tập $minutes phút";
      total = minutes * 60;
      remain = total;
      _running = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    minuteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : remain / total;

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

              Text(
                workoutName,
                style: const TextStyle(
                  fontSize: 15,
                  color: Color(0xFF455A64),
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 12),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 18),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F6F4),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: const Color(0xFFE0E7E4)),
                ),
                child: Column(
                  children: [
                    Text(
                      fmt(remain),
                      style: const TextStyle(
                        fontSize: 44,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF263238),
                      ),
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: 1 - progress,
                      minHeight: 8,
                      backgroundColor: Colors.grey.shade300,
                      color: const Color(0xFF5A7F71),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: minuteCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: "Nhập số phút tập",
                        hintText: "Ví dụ: 20",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _running ? null : setCustomWorkout,
                    child: const Text("Set"),
                  ),
                ],
              ),

              const SizedBox(height: 14),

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
                "Gợi ý nhanh",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF263238),
                ),
              ),

              const SizedBox(height: 10),

              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  _quickButton("5 phút", 5),
                  _quickButton("10 phút", 10),
                  _quickButton("15 phút", 15),
                  _quickButton("30 phút", 30),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _quickButton(String label, int minutes) {
    return OutlinedButton(
      onPressed: _running
          ? null
          : () {
              minuteCtrl.text = minutes.toString();
              setCustomWorkout();
            },
      child: Text(label),
    );
  }
}