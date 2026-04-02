import 'package:flutter/material.dart';

class BookingPage extends StatelessWidget {
  const BookingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E7EB),
      floatingActionButton: FloatingActionButton(
        mini: true,
        backgroundColor: const Color(0xFFABABAB),
        onPressed: () {},
        child: const Icon(Icons.arrow_upward, color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Заголовок
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 25),
              color: const Color(0xFFD4D8E8),
              child: const Text(
                "Забронювати будиночок",
                style: TextStyle(
                  fontSize: 28,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF1E263E),
                ),
              ),
            ),

            // Випадаючий список
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 100, vertical: 20),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB),
                border: Border.all(color: Colors.black26, width: 1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Оберіть місцерозташування", style: TextStyle(color: Colors.black54)),
                  Icon(Icons.arrow_drop_down, color: Colors.black),
                ],
              ),
            ),

            // Список карток
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100),
              child: Column(
                children: [
                  _bookingCard(
                    "Незвідана Бакота",
                    "У Хмельницькій області розташований загублений край - Бакота...",
                    "assets/images/bakota.png",
                    onTap: () {}, // Кнопка нічого не робить
                  ),
                  _bookingCard(
                    "Полонини Карпат",
                    "Полонини Карпат, у селі Орів посеред гір розташувався затишний куточок...",
                    "assets/images/carpat.png",
                    onTap: () => Navigator.pushNamed(context, '/detailPage'), // РОБОЧА КНОПКА
                  ),
                  _bookingCard(
                    "Автентична Київщина",
                    "Неподалік центра Києва розташувалось автентичне українське село...",
                    "assets/images/kiev.png",
                    onTap: () {},
                  ),
                  _bookingCard(
                    "Нетипова Одещина",
                    "В Одеській області знаходиться мальовниче містечко Вилкове...",
                    "assets/images/odessa.png",
                    onTap: () {},
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            // Футер
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: const Color(0xFF1E263E),
              child: const Text(
                "© 2021 HolidayTime. All rights reserved.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _bookingCard(String title, String description, String imagePath, {VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 25),
      padding: const EdgeInsets.all(20),
      color: const Color(0xFFC1C1C3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(imagePath, width: 250, height: 150, fit: BoxFit.cover),
          const SizedBox(width: 30),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, fontStyle: FontStyle.italic, color: Color(0xFF1E263E)),
                    ),
                    const Icon(Icons.star, color: Colors.white, size: 30),
                  ],
                ),
                const Divider(color: Colors.white, thickness: 2),
                const SizedBox(height: 10),
                Text(description, style: const TextStyle(fontSize: 16, color: Color(0xFF1E263E))),
                const SizedBox(height: 15),
                Align(
                  alignment: Alignment.bottomRight,
                  child: ElevatedButton(
                    onPressed: onTap, // Передаємо функцію натискання сюди
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E263E),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const Text("Детальніше", style: TextStyle(color: Colors.white)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}