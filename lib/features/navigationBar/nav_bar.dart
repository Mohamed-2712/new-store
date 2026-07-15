import 'package:flutter/material.dart';

import '../../helpers/app_colors.dart';
import 'home/home.dart';

class Navbar extends StatefulWidget {
  const Navbar({super.key});

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  int currentIndex = 0;

  final List<Widget> pages = [Home()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: pages[currentIndex],

      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xffE0E0E0))),
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: currentIndex,
          selectedItemColor: AppColors.primaryColor,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          onTap: (index) {
            setState(() {
              currentIndex = index;
            });
          },
          items: [
            BottomNavigationBarItem(label: "",
              icon: Icon(Icons.home_outlined),
            ),
            BottomNavigationBarItem(label: "",
              icon: Icon(Icons.search),
            ),
            BottomNavigationBarItem(label: "",
              icon: Icon(Icons.shopping_bag),
            ),
            BottomNavigationBarItem(label: "",
              icon: Icon(Icons.person),
            ),
          ],
        ),
      ),
    );
  }
}
