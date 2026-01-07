import 'package:flutter/material.dart';
import 'package:my_app/data/Notifiers.dart';

class NavButtom extends StatelessWidget {
  const NavButtom({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(valueListenable: selectedPageNotifiers, builder: (context, selectedPage, child) {
      return NavigationBar(destinations: [
      NavigationDestination(icon: Icon(Icons.home), label: 'Trang chủ'),
      NavigationDestination(icon: Icon(Icons.menu), label: 'Thực đơn'),
      NavigationDestination(icon: Icon(Icons.bike_scooter), label: 'Thể dục'),
      NavigationDestination(icon: Icon(Icons.book), label: 'Đọc sách'),
      NavigationDestination(icon: Icon(Icons.local_drink), label: 'Uống nước'),
      NavigationDestination(icon: Icon(Icons.highlight), label: "Ghi chú")
    ],
      selectedIndex: selectedPage,
      onDestinationSelected: (int value) {
        selectedPageNotifiers.value = value;
      },
    );
    },);
  }
}