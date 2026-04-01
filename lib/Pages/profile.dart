import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  static const Color subHeaderColor = Color(0xFFD4D8E8);
  static const Color cardBgColor = Color(0xFFC4C8D4);
  static const Color headerFooterColor = Color(0xFF1E263E);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E7EB),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight, 
              ),
              child: IntrinsicHeight(
                child: Column(
                  children: [
                    // 1. Навігація
                    Container(
                      color: headerFooterColor,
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

                    // 2. Підзаголовок
                    Container(
                      width: double.infinity,
                      color: subHeaderColor,
                      padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 80),
                      child: const Text(
                        "Особистий кабінет",
                        style: TextStyle(
                          fontSize: 28,
                          fontStyle: FontStyle.italic,
                          color: headerFooterColor,
                        ),
                      ),
                    ),

                    // 3. Центральна частина
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(height: 40),
                          Center(
                            child: Container(
                              width: 850, 
                              padding: const EdgeInsets.all(50), 
                              decoration: BoxDecoration(
                                color: cardBgColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  )
                                ],
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Ліва частина
                                  Column(
                                    children: [
                                      const CircleAvatar(
                                        radius: 65, 
                                        backgroundColor: Colors.white,
                                        child: Icon(Icons.person_outline, size: 80, color: Colors.black),
                                      ),
                                      const SizedBox(height: 30),
                                      _actionButton("Змінити аватар", const Color(0xFF7481A4)),
                                      const SizedBox(height: 15),
                                      _actionButton("Налаштування", const Color(0xFF4F5666)),
                                    ],
                                  ),
                                  const SizedBox(width: 60), 
                                  // Права частина
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        _infoField("Петров Іван Іванович", isName: true),
                                        _infoField("Стать:", value: "чоловіча"),
                                        _infoField("Дата народження:", value: "10.02.1998"),
                                        _infoField("Мобільний телефон:", value: "+38(097)346-72-50"),
                                        _infoField("Ел. пошта:", value: "petrov@gmail.com"),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),
                          // Кнопка Вийти
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: headerFooterColor,
                              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 18),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                            ),
                            child: const Text("Вийти", style: TextStyle(color: Colors.white, fontSize: 16)),
                          ),
                          const SizedBox(height: 60),
                        ],
                      ),
                    ),

                    // 4. Футер 
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),
                      color: headerFooterColor,
                      child: const Text(
                        "© 2021 HolidayTime. All rights reserved.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _actionButton(String text, Color color) {
    return SizedBox(
      width: 160, 
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          padding: const EdgeInsets.symmetric(vertical: 12),
        ),
        child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 13)),
      ),
    );
  }

  Widget _infoField(String label, {String? value, bool isName = false}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10), // Більше місця між рядками
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.white, width: 2)),
      ),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(
            color: Color(0xFF2E3852),
            fontSize: 20, 
            fontStyle: FontStyle.italic,
          ),
          children: [
            TextSpan(
              text: label,
              style: TextStyle(fontWeight: isName ? FontWeight.bold : FontWeight.normal),
            ),
            if (value != null)
              TextSpan(
                text: " $value",
                style: const TextStyle(fontWeight: FontWeight.normal),
              ),
          ],
        ),
      ),
    );
  }
}