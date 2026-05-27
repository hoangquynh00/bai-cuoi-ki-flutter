import 'package:flutter/material.dart';
import 'package:my_app/data/Notifiers.dart';

class NavButtom extends StatelessWidget {
  const NavButtom({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: userRoleNotifier,
      builder: (context, role, child) {
        final bool isAdmin = role == "admin";

        final destinations = [
          const NavigationDestination(icon: Icon(Icons.home), label: 'Trang chủ'),
          const NavigationDestination(icon: Icon(Icons.menu), label: 'Thực đơn'),
          const NavigationDestination(icon: Icon(Icons.bike_scooter), label: 'Thể dục'),
          const NavigationDestination(icon: Icon(Icons.book), label: 'Đọc sách'),
          const NavigationDestination(icon: Icon(Icons.local_drink), label: 'Uống nước'),
          const NavigationDestination(icon: Icon(Icons.highlight), label: "Ghi chú"),

          if (isAdmin)
            const NavigationDestination(
              icon: Icon(Icons.restaurant_menu),
              label: "Admin món",
            ),

          if (isAdmin)
            const NavigationDestination(
              icon: Icon(Icons.library_books),
              label: "Admin sách",
            ),
        ];

        return ValueListenableBuilder(
          valueListenable: selectedPageNotifiers,
          builder: (context, selectedPage, child) {
            if (selectedPage >= destinations.length) {
              selectedPageNotifiers.value = 0;
            }

            return NavigationBar(
              destinations: destinations,
              selectedIndex: selectedPage >= destinations.length ? 0 : selectedPage,
              onDestinationSelected: (int value) {
                selectedPageNotifiers.value = value;
              },
            );
          },
        );
      },
    );
  }
}