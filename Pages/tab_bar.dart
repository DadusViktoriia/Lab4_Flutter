import 'package:flutter/material.dart';
import 'home_page.dart';
import 'profile_page.dart';
import 'search_page.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  State<CustomBottomNavigationBar> createState() => _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const Home(),
    const SearchPage(),
    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        margin: const EdgeInsets.only(bottom: 20, left: 60, right: 60),
        height: 60,
        decoration: BoxDecoration(
          color: const Color(0xFFFD5D69),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _navItem('assets/images/Home.png', 0),
            _navItem('assets/images/Search.png', 1),
            _navItem('assets/images/Profile.png', 2),
          ],
        ),
      ),
      extendBody: true,
    );
  }

  Widget _navItem(String imagePath, int index) {
    return IconButton(
      icon: Image.asset(
        imagePath,
        width: 28,
        height: 28,
        color: _selectedIndex == index ? Colors.white : Colors.white70,
      ),
      onPressed: () => setState(() => _selectedIndex = index),
    );
  }
}