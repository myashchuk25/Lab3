import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final PageController _pageController = PageController();

  final List<Map<String, String>> sliderData = [
    {
      "text": "Полонини Карпат, у селі Орів посеред гір розташувався затишний куточок для незабутніх вражень. Справжні українські гори, власноручне сироваріння на полонині, водоспади та вікові дерева чекають на Вас.",
      "image": "assets/images/home_page2.png",
    },
    {
      "text": "Неподалік центра Києва розташувалось автентичне українське село на території однойменного села Пирогово. Дерев’яні млини, запашний хліб, приготовлений своїми руками, українські пісні та багато іншого чекає на вас уже зараз.",
      "image": "assets/images/kiev.png", 
    },
    {
      "text": "У Хмельницькій області розташований загублений край - Бакота. Мальовничий каньйон з давньою історією захоплює своїми просторами та незвичною атмосферою. Бджільництво, свіжий мед із польових трав, дотик до природи.",
      "image": "assets/images/bakota.png",
    },
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE5E7EB),
      floatingActionButton: FloatingActionButton(
        mini: true,
        backgroundColor: const Color(0xFFABABAB),
        onPressed: () {
          _pageController.animateToPage(0, duration: const Duration(milliseconds: 500), curve: Curves.easeInOut);
        },
        child: const Icon(Icons.arrow_upward, color: Colors.white),
      ),
      body: SingleChildScrollView(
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

            // 2. Геро-секція
            Container(
              height: 400,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('assets/images/home_page1.jpg'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                color: Colors.black.withOpacity(0.3),
                alignment: Alignment.center,
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("HolidayTime", style: TextStyle(color: Colors.white, fontSize: 60, fontWeight: FontWeight.bold)),
                    Text("Автентичний відпочинок серед українського колориту!",
                        style: TextStyle(color: Colors.white, fontSize: 27)),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 3.Слайдер
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                height: 450,
                child: Stack(
                  children: [
                    PageView.builder(
                      controller: _pageController,
                      itemCount: sliderData.length,
                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(sliderData[index]["image"]!),
                              fit: BoxFit.cover,
                            ),
                          ),
                          alignment: Alignment.bottomLeft,
                          child: Container(
                            width: 600,
                            padding: const EdgeInsets.all(25),
                            color: Colors.white.withOpacity(0.85),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  sliderData[index]["text"]!,
                                  style: const TextStyle(fontStyle: FontStyle.italic, color: Color(0xFF4B5563)),
                                ),
                                const SizedBox(height: 10),
                                ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1E263E)),
                                  child: const Text("Переглянути →", style: TextStyle(color: Colors.white)),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    Positioned(
                      right: 10,
                      bottom: 10,
                      child: Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                            onPressed: () => _pageController.previousPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
                            onPressed: () => _pageController.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 4. Інфо-блок
            Container(
              width: 1500,
              height: 400,
              color: const Color(0xFFC1C1C3),
              padding: const EdgeInsets.all(30),
              margin: const EdgeInsets.all(20),
              child: Row(
                children: [
                  Expanded(
                    child: Image.asset('assets/images/home_page3.png', height: 340, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Container(
                      height: 340,
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      color: Colors.white.withOpacity(0.5),
                      alignment: Alignment.center,
                      child: const Text(
                        "Активний відпочинок у нетипових локаціях.\nНезаймана природа та місцевий колорит\nподарують Вам незабутні враження.",
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 20, color: Color(0xFF1E263E), height: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // 5. Форма зворотного зв'язку
            Center(
              child: Container(
                width: 400,
                color: const Color(0xFFF3F4F6),
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(30.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text("Зворотній зв'язок",
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF4B5563))),
                          ),
                          SizedBox(height: 30),
                          Text("Ім'я", style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4B5563))),
                          SizedBox(height: 8),
                          TextField(
                              decoration:
                                  InputDecoration(fillColor: Colors.white, filled: true, border: OutlineInputBorder())),
                          SizedBox(height: 20),
                          Text("Номер телефону",
                              style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF4B5563))),
                          SizedBox(height: 8),
                          TextField(
                              decoration:
                                  InputDecoration(fillColor: Colors.white, filled: true, border: OutlineInputBorder())),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF424663),
                          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
                        ),
                        child: const Text("Запросити виклик", style: TextStyle(color: Colors.white, fontSize: 18)),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 50),

            // 6. Футер
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              color: const Color(0xFF1E263E),
              child: const Text("© 2021 HolidayTime. All rights reserved.",
                  textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 12)),
            ),
          ],
        ),
      ),
    );
  }
}