import 'package:flutter/material.dart';
import 'docbao_detail_page.dart';

class DocbaoPage extends StatelessWidget {
  const DocbaoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [

        // ===== BÀI 1 =====
        _item(
          context,
          title: "🥦 Lợi ích của ăn chay",
          subtitle: "Ăn chay giúp cơ thể khỏe mạnh hơn",
          content:
              "Ăn chay không chỉ là một chế độ ăn uống mà còn là một lối sống "
              "lành mạnh đang được nhiều người lựa chọn trong xã hội hiện đại.\n\n"
              "Chế độ ăn chay giúp giảm nguy cơ mắc các bệnh tim mạch, cao huyết áp "
              "và tiểu đường. Rau củ và các loại đậu cung cấp nhiều chất xơ, "
              "vitamin và khoáng chất cần thiết cho cơ thể.\n\n"
              "Ngoài ra, ăn chay còn giúp tinh thần thư thái, giảm căng thẳng "
              "và tăng cường năng lượng tích cực mỗi ngày.",
        ),

        // ===== BÀI 2 =====
        _item(
          context,
          title: "🌱 Ăn chay và môi trường",
          subtitle: "Ăn chay giúp bảo vệ trái đất",
          content:
              "Ăn chay được xem là một trong những giải pháp bền vững giúp "
              "bảo vệ môi trường sống.\n\n"
              "Ngành chăn nuôi tiêu thụ nhiều tài nguyên nước và thải ra "
              "lượng lớn khí nhà kính. Việc giảm tiêu thụ thịt sẽ giúp "
              "giảm áp lực lên môi trường.\n\n"
              "Mỗi bữa ăn chay là một hành động nhỏ góp phần bảo vệ "
              "trái đất xanh hơn.",
        ),

        // ===== BÀI 3 =====
        _item(
          context,
          title: "🍀 Thiền và lối sống xanh",
          subtitle: "Giữ tâm trí bình an mỗi ngày",
          content:
              "Thiền giúp con người quay về với hiện tại và lắng nghe "
              "cảm xúc của chính mình.\n\n"
              "Chỉ cần vài phút thiền mỗi ngày, bạn có thể giảm căng thẳng, "
              "lo âu và tìm lại sự cân bằng trong cuộc sống.\n\n"
              "Kết hợp thiền với lối sống xanh sẽ mang lại sự hài hòa "
              "giữa thể chất và tinh thần.",
        ),

        // ===== BÀI 4 =====
        _item(
          context,
          title: "🥗 Bữa sáng chay đơn giản",
          subtitle: "Khởi đầu ngày mới nhẹ nhàng",
          content:
              "Bữa sáng là bữa ăn quan trọng giúp cung cấp năng lượng "
              "cho cả ngày dài.\n\n"
              "Một bữa sáng chay đơn giản có thể gồm cháo yến mạch, "
              "bánh mì nguyên cám hoặc trái cây tươi.\n\n"
              "Ăn sáng lành mạnh giúp tinh thần tỉnh táo và làm việc hiệu quả hơn.",
        ),

        // ===== BÀI 5 =====
        _item(
          context,
          title: "🍵 Uống trà và sức khỏe",
          subtitle: "Thói quen tốt mỗi ngày",
          content:
              "Uống trà là một thói quen tốt cho sức khỏe nếu được "
              "thực hiện đúng cách.\n\n"
              "Trà xanh giúp chống oxy hóa, hỗ trợ tiêu hóa "
              "và giúp cơ thể thư giãn.\n\n"
              "Một tách trà ấm mỗi ngày có thể mang lại "
              "cảm giác bình yên và dễ chịu.",
        ),

        // ===== BÀI 6 =====
        _item(
          context,
          title: "🥕 Rau củ theo mùa",
          subtitle: "Lựa chọn thực phẩm thông minh",
          content:
              "Rau củ theo mùa thường tươi ngon và giàu dinh dưỡng hơn.\n\n"
              "Việc sử dụng rau củ theo mùa còn giúp giảm chi phí "
              "và bảo vệ môi trường.\n\n"
              "Hãy ưu tiên lựa chọn thực phẩm địa phương "
              "và theo mùa để có bữa ăn lành mạnh.",
        ),

        // ===== BÀI 7 =====
        _item(
          context,
          title: "🧘‍♀️ Tập thể dục nhẹ mỗi ngày",
          subtitle: "Giữ cơ thể linh hoạt",
          content:
              "Không cần tập luyện quá nặng, chỉ cần vận động nhẹ "
              "mỗi ngày cũng mang lại nhiều lợi ích.\n\n"
              "Đi bộ, yoga hoặc giãn cơ giúp cải thiện sức khỏe "
              "và giảm căng thẳng.\n\n"
              "Duy trì thói quen vận động giúp cơ thể "
              "luôn dẻo dai và tràn đầy năng lượng.",
        ),

        // ===== BÀI 8 =====
        _item(
          context,
          title: "💚 Yêu thương bản thân",
          subtitle: "Bắt đầu từ những điều nhỏ",
          content:
              "Yêu thương bản thân là nền tảng của một cuộc sống hạnh phúc.\n\n"
              "Hãy dành thời gian chăm sóc sức khỏe, ăn uống lành mạnh "
              "và nghỉ ngơi hợp lý.\n\n"
              "Những thay đổi nhỏ mỗi ngày sẽ tạo nên "
              "sự khác biệt lớn trong tương lai.",
        ),
      ],
    );
  }

  // ===== ITEM DÙNG CHUNG =====
  Widget _item(
    BuildContext context, {
    required String title,
    required String subtitle,
    required String content,
  }) {
    return Column(
      children: [
        ListTile(
          leading: const Icon(Icons.article),
          title: Text(title),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.menu_book),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => DocbaoDetailPage(
                  title: title,
                  content: content,
                ),
              ),
            );
          },
        ),
        const Divider(),
      ],
    );
  }
}
