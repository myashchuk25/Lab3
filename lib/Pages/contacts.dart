import 'package:flutter/material.dart';

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E7EB),
      body: SizedBox(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            // 1. Навігація
            Container(
              color: const Color(0xFF1E263E),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: const Row(
                children: [
                  Icon(Icons.terrain, color: Colors.white, size: 40),
                  Spacer(),
                  Text(
                    "ГОЛОВНА     ПРО НАС     ЗАБРОНЮВАТИ     КОНТАКТИ     ОСОБИСТИЙ КАБІНЕТ",
                    style: TextStyle(color: Colors.white, fontSize: 11),
                  ),
                ],
              ),
            ),

            // 2. Заголовок 
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 30),
              // ЗМІНЕНО КОЛІР ТУТ: тепер він Color(0xFFD4D8E8)
              color: const Color(0xFFD4D8E8), 
              child: const Text(
                "Контакти",
                style: TextStyle(
                  fontSize: 32,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF1E263E),
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),

            // 3. Основна частина 
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(60.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center, // Центруємо контент по вертикалі
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _contactItem("Телефон", "+38(097)119-89-83"),
                        _contactItem("Графік роботи", "пн-пт 08:00-22:00\nсб 09:00-21:00\nвс 10:00-20:00"),
                        _contactItem("Ел. пошта", "hello@gmail.com"),
                      ],
                    ),
                    const SizedBox(height: 50),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _contactItem("Адреса офісу", "м. Київ, вул. Малевича, буд. 4"),
                        Container(
                          width: 450,
                          height: 200,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            image: const DecorationImage(
                              image: AssetImage('assets/images/map.png'),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // 4. Футер 
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              color: const Color(0xFF1E263E),
              child: const Text(
                "© 2021 HolidayTime. All rights reserved.",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactItem(String title, String content) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Color(0xFF1E263E),
            decoration: TextDecoration.underline,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          content,
          style: const TextStyle(
            fontSize: 18,
            color: Color(0xFF1E263E),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}