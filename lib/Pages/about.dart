import 'package:flutter/material.dart';

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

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

            // 2. Заголовок "Про нас"
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 25),
              color: const Color(0xFFD4D8E8), 
              child: const Text(
                "Про нас",
                style: TextStyle(
                  fontSize: 32,
                  fontStyle: FontStyle.italic,
                  color: Color(0xFF1E263E),
                ),
              ),
            ),

            // 3. Основний контент 
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 80, vertical: 15),
                    height: 180, 
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/about.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      color: Colors.black.withOpacity(0.4),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "HolidayTime",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Відпочинок, емоції, враження, нетипові маршрути, неймовірні локації -\nце все про сільський еко-туризм в Україні",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Текстовий блок
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 80, vertical: 10),
                    padding: const EdgeInsets.all(30),
                    color: const Color(0xFFD1D5DB),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Наша команда зібрала найколоритніші місця нашої країни саме для тебе.\n",
                          style: TextStyle(fontSize: 16, color: Color(0xFF1E263E)),
                        ),
                        Text(
                          "Місія нашої компанії подарувати незабутні враження та показати Україну з іншої сторони. Пройти разом з Вами лісовими стежками, щоб попоїсти свіжого карпатського сиру. Пірнути у каньйон та побачити занурене під товщу років село Бакота. Покататись на гандолах в “українській Венеції”.\n",
                          style: TextStyle(fontSize: 16, color: Color(0xFF1E263E), height: 1.3),
                        ),
                        Text(
                          "Пізнати Україну разом!",
                          style: TextStyle(fontSize: 16, color: Color(0xFF1E263E), height: 1.3),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 4. Футер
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
}