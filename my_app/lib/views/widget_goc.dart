import 'package:flutter/material.dart';
import 'package:my_app/data/Notifiers.dart';
import 'package:my_app/views/buttom/nav_buttom.dart';
import 'package:my_app/views/pages/dangnhap_page.dart';
import 'package:my_app/views/pages/docbao_page.dart';
import 'package:my_app/views/pages/theduc_page.dart';
import 'package:my_app/views/pages/thucdon_page.dart';
import 'package:my_app/views/pages/todo_page.dart';
import 'package:my_app/views/pages/trangchu_page.dart';
import 'package:my_app/views/pages/uongnuoc_page.dart';
import 'package:my_app/views/pages/admin_meal_page.dart';
import 'package:my_app/views/pages/admin_book_page.dart';

List<Widget> pages = [
  TrangchuPage(),
  ThucdonPage(),
  TheducPage(),
  DocbaoPage(),
  UongnuocPage(),
  TodoPage(),
  AdminMealPage(),
  AdminBookPage(),
];

class WidgetGoc extends StatelessWidget {
  const WidgetGoc({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Ứng dụng sức khỏe người ăn chay"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              userRoleNotifier.value = "user";
              authTokenNotifier.value = "";
              selectedPageNotifiers.value = 0;

              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) {
                  return DangnhapPage();
                }),
              );
            },
            icon: Icon(Icons.logout),
          ),
          IconButton(
            onPressed: () {
              isDarkMoodNotifiers.value = !isDarkMoodNotifiers.value;
            },
            icon: ValueListenableBuilder(
              valueListenable: isDarkMoodNotifiers,
              builder: (context, isDarkMode, child) {
                return isDarkMode ? Icon(Icons.dark_mode) : Icon(Icons.light_mode);
              },
            ),
          )
        ],
      ),
      body: ValueListenableBuilder(
        valueListenable: selectedPageNotifiers,
        builder: (context, selectedPage, child) {
          return pages.elementAt(selectedPage);
        },
      ),
      bottomNavigationBar: NavButtom(),
    );
  }
}