import 'package:flutter/material.dart';

class BookingDetailPage extends StatelessWidget {
  const BookingDetailPage({super.key});

  static const Color headerFooterColor = Color(0xFF1E263E);
  static const Color subHeaderColor = Color(0xFFD4D8E8);
  static const Color cardBgColor = Color(0xFFC4C8D4);
  static const Color tableHeaderColor = Color(0xFF535D77);
  static const Color inputBgColor = Color(0xFFE0E0E0);
  static const Color buttonGreyColor = Color(0xFF7481A4);

  @override
  Widget build(BuildContext context) {
    const defaultStyle = TextStyle(
      fontFamily: 'Roboto',
      fontStyle: FontStyle.italic,
      color: Color(0xFF2E3852),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFE5E7EB),
      body: SingleChildScrollView(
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
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 80),
              child: Text(
                "Бронювання будиночка в Карпатах",
                style: defaultStyle.copyWith(fontSize: 24, color: headerFooterColor),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Кнопка Назад
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white, size: 18),
                    label: const Text("Назад", style: TextStyle(color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: headerFooterColor,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 0,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // 3. Галерея та опис
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Ліва частина
                      Expanded(
                        flex: 2,
                        child: AspectRatio(
                          aspectRatio: 3 / 2,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: Image.asset(
                              'assets/images/image_11.png', 
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey, child: const Icon(Icons.image)),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 15),
                      // Середня частина
                      Expanded(
                        flex: 1,
                        child: Column(
                          children: [
                            AspectRatio(
                              aspectRatio: 3 / 2,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: Image.asset(
                                  'assets/images/image_10.png', 
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey),
                                ),
                              ),
                            ),
                            const SizedBox(height: 15),
                            AspectRatio(
                              aspectRatio: 3 / 2,
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(4),
                                child: Image.asset(
                                  'assets/images/image_9.png', 
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 30),
                      // Права частина
                      Expanded(
                        flex: 2,
                        child: Text(
                          "Затишні дерев'яні будиночки, які заховались на окраїні лісу, зустрічатимуть Вас чудовим краєвидом на ранкові полонини.\n\n"
                          "Ви можете обрати кількість кімнат та місце, яке буде ідеальним для Вас. Територія, на якій базуються будиночки, підійде як і для великих компаній, яким потрібно бути поряд у декількох будинках, так і для пар, які хочуть бути наодинці.",
                          style: defaultStyle.copyWith(fontSize: 16, height: 1.5),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
                  const Center(
                    child: Text("Наявність місць",
                        style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: headerFooterColor)),
                  ),
                  const SizedBox(height: 20),

                  // 4. Форма 
                  Container(
                    padding: const EdgeInsets.all(25),
                    color: cardBgColor,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        _datePickerField("Дата заїзду", inputBgColor),
                        const SizedBox(width: 15),
                        _datePickerField("Дата виїзду", inputBgColor),
                        const SizedBox(width: 15),
                        _numberField("Номери", 1, inputBgColor),
                        const SizedBox(width: 10),
                        _numberField("Дорослі", 2, inputBgColor),
                        const SizedBox(width: 10),
                        _numberField("Діти", 0, inputBgColor),
                        const Spacer(),
                        ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: headerFooterColor,
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          child: const Text("Перевірити наявність\nвільних місць",
                              textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 11)),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // 5. Таблиця 
                  Table(
                    columnWidths: const {
                      0: FlexColumnWidth(1),
                      1: FlexColumnWidth(3),
                      2: FlexColumnWidth(1.5),
                    },
                    border: TableBorder.all(color: Colors.grey.withOpacity(0.3)),
                    children: [
                      TableRow(
                        decoration: const BoxDecoration(color: tableHeaderColor),
                        children: [
                          _tableHeader("Вміщує", defaultStyle),
                          _tableHeader("Тип розміщення", defaultStyle),
                          _tableHeader("Ціна", defaultStyle),
                        ],
                      ),
                      TableRow(
                        decoration: const BoxDecoration(color: Color(0xFFD1D5DB)),
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 35),
                            child: Icon(Icons.people, size: 45, color: Color(0xFF2E3852)),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text("Двомісний номер",
                                    style: defaultStyle.copyWith(fontSize: 18, fontWeight: FontWeight.bold)),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    const Icon(Icons.king_bed_outlined, size: 26, color: Color(0xFF2E3852)),
                                    const SizedBox(width: 8),
                                    Text("1 широке двоспальне ліжко", style: defaultStyle.copyWith(fontSize: 14)),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 45),
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: buttonGreyColor,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                                  elevation: 0,
                                ),
                                child: Text("Показати ціни", style: defaultStyle.copyWith(color: Colors.white, fontSize: 12)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            // 6. Футер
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
    );
  }

  Widget _tableHeader(String text, TextStyle baseStyle) {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Text(text, style: baseStyle.copyWith(color: Colors.white, fontSize: 16)),
    );
  }

  Widget _datePickerField(String label, Color bgColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: headerFooterColor)),
        const SizedBox(height: 3),
        Container(
          width: 160,
          height: 35,
          color: bgColor,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: const Row(
            children: [
              Icon(Icons.calendar_month, size: 18, color: headerFooterColor),
              SizedBox(width: 5),
              Text("Дата заїзду", style: TextStyle(color: headerFooterColor, fontSize: 11, fontStyle: FontStyle.italic)),
              Spacer(),
              Icon(Icons.arrow_drop_down, color: headerFooterColor),
            ],
          ),
        ),
      ],
    );
  }

  Widget _numberField(String label, int value, Color bgColor) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 11, color: headerFooterColor)),
        const SizedBox(height: 3),
        Row(
          children: [
            Container(
              width: 35,
              height: 35,
              color: bgColor,
              alignment: Alignment.center,
              child: Text("$value", style: const TextStyle(color: headerFooterColor)),
            ),
            const Column(
              children: [
                Icon(Icons.arrow_drop_up, size: 16, color: headerFooterColor),
                Icon(Icons.arrow_drop_down, size: 16, color: headerFooterColor),
              ],
            )
          ],
        ),
      ],
    );
  }
}