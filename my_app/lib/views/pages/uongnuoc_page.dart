import 'package:flutter/material.dart';

class UongnuocPage extends StatefulWidget {
  const UongnuocPage({super.key});

  @override
  State<UongnuocPage> createState() => _UongnuocPageState();
}

class _UongnuocPageState extends State<UongnuocPage> {
  List<bool> daUong = List.generate(8, (_) => false);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView( // ✅ chống overflow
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

            GridView.builder(
              shrinkWrap: true, // ✅ cho GridView co theo nội dung
              physics: const NeverScrollableScrollPhysics(), // ✅ tránh scroll lồng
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
                    setState(() => daUong[index] = !daUong[index]);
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
