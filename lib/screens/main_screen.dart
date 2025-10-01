import 'package:flutter/material.dart';
import 'ratings_screen.dart';
import 'minicups_screen.dart';
import 'stream_screen.dart';
import 'payment_screen.dart';
import 'profile_screen.dart';
import 'stats_screen.dart';
import 'login_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 2; // по умолчанию — Домой

  final List<Widget> _pages = const [
    RatingsScreen(),
    MinicupsScreen(),
    Center(child: Text("Главная / Домой", style: TextStyle(fontSize: 20))),
    StreamScreen(),
    PaymentScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();
    if (context.mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isHome = _selectedIndex == 2; // только для "Главная"

    return Scaffold(
      appBar: AppBar(
        leading: PopupMenuButton<String>(
          child: const CircleAvatar(child: Icon(Icons.person)),
          onSelected: (value) {
            if (value == 'profile') {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const ProfileScreen()));
            } else if (value == 'stats') {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const StatsScreen()));
            } else if (value == 'logout') {
              _logout(context);
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'profile', child: Text('Профиль')),
            const PopupMenuItem(value: 'stats', child: Text('Статистика')),
            const PopupMenuItem(value: 'logout', child: Text('Выход')),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _logout(context),
          ),
        ],
        title: const Text("Статус: онлайн"),
        centerTitle: true,
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          // отображаем выбранную страницу
          _pages[_selectedIndex],

          // стол и стулья только на "Главная"
          if (isHome)
            LayoutBuilder(
              builder: (context, constraints) {
                final tableWidth = constraints.maxWidth * 0.55;
                final tableHeight = constraints.maxHeight * 0.6;
                final centerX = constraints.maxWidth / 2;
                final centerY = constraints.maxHeight / 2;

                // координаты стульев относительно стола (в процентах)
                final chairsOffsets = [
                  Offset(-0.625, -0.375), // I
                  Offset(-0.625, -0.125), // II
                  Offset(-0.625, 0.125),  // III
                  Offset(-0.625, 0.375),  // IV
                  Offset(0.175, -0.575),  // V
                  Offset(-0.175, -0.575), // VI
                  Offset(0.625, 0.375),   // VII
                  Offset(0.625, 0.125),   // VIII
                  Offset(0.625, -0.125),  // IX
                  Offset(0.625, -0.375),  // X
                ];

                return Stack(
                  children: [
                    // Стол
                    Positioned(
                      left: centerX - tableWidth / 2,
                      top: centerY - tableHeight / 2,
                      width: tableWidth,
                      height: tableHeight,
                      child: Image.asset('assets/images/table.png', fit: BoxFit.fill),
                    ),
                    // Стулья
                    for (int i = 0; i < chairsOffsets.length; i++)
                      Positioned(
                        left: centerX +
                            chairsOffsets[i].dx * tableWidth -
                            (tableWidth * 0.07),
                        top: centerY +
                            chairsOffsets[i].dy * tableHeight -
                            (tableHeight * 0.07),
                        width: tableWidth * 0.14,
                        height: tableWidth * 0.14, // квадратные стулья
                        child: Icon(
                          Icons.chair,
                          size: tableWidth * 0.14,
                          color: Colors.brown,
                        ),
                      ),
                  ],
                );
              },
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.star), label: "Рейтинги"),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: "Миникапы"),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Главная"),
          BottomNavigationBarItem(icon: Icon(Icons.live_tv), label: "Трансляция"),
          BottomNavigationBarItem(icon: Icon(Icons.payment), label: "Оплата"),
        ],
      ),

    );
  }
}
