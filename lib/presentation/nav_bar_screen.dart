import 'package:demo_application/presentation/wallets_page.dart';
import 'package:flutter/material.dart';

class NavBarScreen extends StatefulWidget {
  const NavBarScreen({super.key});

  @override
  State<NavBarScreen> createState() => _NavBarScreenState();
}

class _NavBarScreenState extends State<NavBarScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [WalletsPage(), Container(), Container()];
  final List<String> _images = [
    "assets/bitcoin wallet icon.png"
        "assets/Card nav icon.png",
    "assets/explore icon.png",
    "assets/reward icon.png",
    "assets/Scan and pay 2 (bottom nav).png",
  ];

  void _onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        selectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Wallet'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Card'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Scan & Pay'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Reward'),
        ],
      ),
    );
  }
}
