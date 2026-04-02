import 'package:flutter/material.dart';
import 'home_page.dart';
import 'about.dart';
import 'booking.dart';
import 'contacts.dart';
import 'profile.dart';

class CustomBottomNavigationBar extends StatefulWidget {
  const CustomBottomNavigationBar({super.key});

  @override
  State<CustomBottomNavigationBar> createState() => _CustomBottomNavigationBarState();
}

class _CustomBottomNavigationBarState extends State<CustomBottomNavigationBar> {
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    const HomePage(),
    const AboutUsPage(),
    const BookingPage(),
    const ContactsPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1E263E),
        automaticallyImplyLeading: false,
        // ВИДАЛЕНО: Icon(Icons.terrain) у title
        elevation: 0,
        toolbarHeight: 0, // Прибираємо висоту основної панелі (де була іконка)
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(60), // Висота вашої навігації
          child: Container(
            color: const Color(0xFF1E263E),
            child: BottomNavigationBar(
              elevation: 0,
              type: BottomNavigationBarType.fixed,
              currentIndex: _selectedIndex,
              selectedItemColor: Colors.white,
              unselectedItemColor: Colors.white60,
              backgroundColor: Colors.transparent,
              onTap: (index) {
                setState(() {
                  _selectedIndex = index;
                });
              },
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home, size: 20), label: 'ГОЛОВНА'),
                BottomNavigationBarItem(icon: Icon(Icons.info, size: 20), label: 'ПРО НАС'),
                BottomNavigationBarItem(icon: Icon(Icons.book, size: 20), label: 'БРОНЮВАННЯ'),
                BottomNavigationBarItem(icon: Icon(Icons.phone, size: 20), label: 'КОНТАКТИ'),
                BottomNavigationBarItem(icon: Icon(Icons.person, size: 20), label: 'ПРОФІЛЬ'),
              ],
            ),
          ),
        ),
      ),
      body: _widgetOptions.elementAt(_selectedIndex),
    );
  }
}