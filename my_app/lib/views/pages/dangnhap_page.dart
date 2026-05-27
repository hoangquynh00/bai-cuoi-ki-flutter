import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_app/data/Notifiers.dart';
import 'package:my_app/views/widget_goc.dart';
import 'dangki_page.dart';
import 'chaomung_page.dart';

class DangnhapPage extends StatefulWidget {
  const DangnhapPage({super.key});

  @override
  State<DangnhapPage> createState() => _DangnhapPageState();
}

class _DangnhapPageState extends State<DangnhapPage> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  String get baseUrl {
    return "http://127.0.0.1:5000";
  }

  Future<void> dangNhap() async {
    try {
      final res = await http.post(
        Uri.parse("$baseUrl/api/auth/login"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "email": emailCtrl.text.trim(),
          "password": passCtrl.text,
        }),
      );

      final data = jsonDecode(res.body);

      if (res.statusCode == 200) {
        authTokenNotifier.value = data["token"] ?? "";
        userRoleNotifier.value = data["user"]["role"] ?? "user";
        selectedPageNotifiers.value = 0;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const WidgetGoc()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data['message'] ?? "Đăng nhập thất bại")),
        );
      }
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Không kết nối được server")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Đăng nhập"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const ChaomungPage()),
            );
          },
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(
                  labelText: "Email",
                  prefixIcon: Icon(Icons.email),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: passCtrl,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: "Mật khẩu",
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: dangNhap,
                  child: const Text("Đăng nhập"),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DangkiPage()),
                  );
                },
                child: const Text(
                  "Chưa có tài khoản? Đăng ký tại đây",
                  style: TextStyle(fontSize: 14),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}