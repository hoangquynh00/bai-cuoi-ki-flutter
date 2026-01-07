import 'package:flutter/material.dart';

class TrangchuPage extends StatelessWidget {
  const TrangchuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Container(
          width: 980, 
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 18,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _Header(),
              SizedBox(height: 18),
              _BulletCard(
                icon: "🌿",
                title: "Không gian sống xanh & khỏe mạnh",
                content:
                    "Chào mừng bạn đến với không gian sống xanh và khỏe mạnh! Tại đây, chúng tôi chia sẻ lối sống ăn chay đơn giản, lành mạnh và dễ áp dụng mỗi ngày. Hãy cùng nuôi dưỡng cơ thể, tâm trí và tinh thần bằng những bữa ăn thuần chay thanh khiết và đầy năng lượng.",
              ),
              SizedBox(height: 14),
              _BulletCard(
                icon: "🌱",
                title: "Bắt đầu từ những lựa chọn nhỏ",
                content:
                    "Sức khỏe bắt đầu từ những lựa chọn nhỏ. Trang web này được tạo ra để giúp bạn tiếp cận phong cách sống ăn chay nhẹ nhàng, khoa học và đầy hứng khởi. Dù bạn là người mới bắt đầu hay đã quen với chế độ ăn xanh, chúng tôi luôn đồng hành cùng bạn trên hành trình yêu thương bản thân và trái đất.",
              ),
              SizedBox(height: 14),
              _BulletCard(
                icon: "🍀",
                title: "Khám phá – dễ làm – giàu năng lượng",
                content:
                    "Đây là nơi bạn khám phá những bữa ăn xanh ngon – bổ – dễ làm, bí quyết chăm sóc bản thân, và cảm hứng sống khỏe mỗi ngày. Cùng nhau, chúng ta xây dựng một lối sống tích cực, cân bằng và tràn đầy năng lượng từ thực vật.",
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFF6F8F7),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: const [
          CircleAvatar(
            radius: 22,
            backgroundColor: Color(0xFFEAF4F1),
            child: Text("💚", style: TextStyle(fontSize: 18)),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Chào mừng bạn đã trở lại",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF263238),
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Hôm nay mình cùng chăm sóc THÂN – TÂM – TRÍ nhé.",
                  style: TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFF607D8B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BulletCard extends StatelessWidget {
  final String icon;
  final String title;
  final String content;

  const _BulletCard({
    required this.icon,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF2F6F4),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE0E7E4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(icon, style: const TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 14),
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
                  content,
                  style: const TextStyle(
                    fontSize: 13.5,
                    height: 1.5,
                    color: Color(0xFF455A64),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
