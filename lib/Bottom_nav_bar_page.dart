import 'package:flutter/material.dart';
import 'package:login_medhub/pages/acount_Page.dart';
import 'package:login_medhub/pages/chat_Page.dart';
import 'package:login_medhub/pages/home_Page.dart';
import 'package:login_medhub/pages/map_Page.dart';
import 'package:login_medhub/pages/story_Page.dart';
import 'package:google_nav_bar/google_nav_bar.dart';

class BottomNavBarPage extends StatefulWidget {
  const BottomNavBarPage({super.key});

  @override
  State<BottomNavBarPage> createState() => _BottomNavBarPageState();
}

class _BottomNavBarPageState extends State<BottomNavBarPage> {
  int currentIndex = 0;

  List<Widget> pages = [
    HomePage(),
    MapPage(),
    ChatPage(),
    StoryPage(),
    AccountPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[currentIndex],
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          child: GNav(
            rippleColor: Colors.grey[800]!,
            hoverColor: Colors.grey[700]!,
            haptic: true,
            tabBorderRadius: 15,
            tabActiveBorder: Border.all(color: Colors.black, width: 1),
            tabBorder: Border.all(color: Colors.grey, width: 1),
            tabShadow: [
              BoxShadow(color: Colors.grey.withOpacity(0.5), blurRadius: 8),
            ],
            curve: Curves.easeOutExpo,
            duration: const Duration(milliseconds: 400),
            gap: 8,
            color: Colors.grey[800],
            activeColor: Colors.blue,
            iconSize: 24,
            tabBackgroundColor: Colors.blue.withOpacity(0.1),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            selectedIndex: currentIndex, // ✅ sync with state
            onTabChange: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            tabs: const [
              GButton(
                icon: Icons.home, // ✅ Flutter built-in
                text: 'Xона',
              ),
              GButton(icon: Icons.map, text: 'Харита'),
              GButton(icon: Icons.chat, text: 'Cӯҳбат'),
              GButton(icon: Icons.history_rounded, text: 'Таърих'),
              GButton(icon: Icons.person, text: 'Профил'),
            ],
          ),
        ),
      ),
    );
  }
}
