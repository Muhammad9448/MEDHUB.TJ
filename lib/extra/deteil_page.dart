import 'package:flutter/material.dart';
import 'package:login_medhub/pages/chat_Page.dart';

class DoctorDetailPage extends StatefulWidget {
  const DoctorDetailPage({super.key});

  @override
  State<DoctorDetailPage> createState() => _DoctorDetailPageState();
}

class _DoctorDetailPageState extends State<DoctorDetailPage> {
  String? selectedDay;
  String? selectedTime;
  bool aboutExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // замина сафед
      appBar: AppBar(
        title: const Text("Тафсилоти духтур"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Контент скролшаванда
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // --- Блоки профил
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 35,
                      backgroundImage: AssetImage(
                        "assets/images/Image (1).png",
                      ),
                    ),
                    const SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Др. Marcus Horizon",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text("Кардиолог"),
                        Row(
                          children: const [
                            Icon(Icons.star, color: Colors.blue, size: 16),
                            SizedBox(width: 4),
                            Text("4.7"),
                            SizedBox(width: 10),
                            Icon(
                              Icons.location_on,
                              color: Colors.grey,
                              size: 16,
                            ),
                            SizedBox(width: 4),
                            Text("800м дур"),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // --- Дар бораи мо (матн + хондан бештар)
                const Text(
                  "Дар бораи мо",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  "Др. Маркус дорои таҷрибаи зиёда аз 10 сол дар соҳаи кардиология буда, "
                  "дар ташхис ва муолиҷаи бемориҳои дил тахассус дорад. Ӯ усулҳои муосири "
                  "табобатро истифода мебарад ва ба ҳар як бемор муносибати инфиродӣ пеш мегирад. "
                  "Мақсади асосӣ — таъмини саломатии дил ва баланд бардоштани сифати зиндагии беморон.",
                  maxLines: aboutExpanded ? null : 3,
                  overflow: aboutExpanded
                      ? TextOverflow.visible
                      : TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.black87),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: TextButton(
                    onPressed: () =>
                        setState(() => aboutExpanded = !aboutExpanded),
                    child: Text(
                      aboutExpanded ? "Пинҳон кардан" : "Хондан бештар »",
                    ),
                  ),
                ),

                const SizedBox(height: 8),

                // --- Сарлавҳаи рӯзҳо
                const Text(
                  "Интихоби рӯз",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 10),

                // --- Рӯзҳо (горизонталӣ)
                SizedBox(
                  height: 80,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildDay("Душ", "21"),
                      _buildDay("Сеш", "22"),
                      _buildDay("Чор", "23"),
                      _buildDay("Пан", "24"),
                      _buildDay("Ҷум", "25"),
                      _buildDay("Шан", "26"),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // --- Сарлавҳаи соатҳо
                const Text(
                  "Интихоби соат",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 10),

                // --- Соатҳо
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _buildTime("09:00 AM"),
                    _buildTime("10:00 AM"),
                    _buildTime("11:00 AM"),
                    _buildTime("01:00 PM"),
                    _buildTime("02:00 PM"),
                    _buildTime("03:00 PM"),
                    _buildTime("04:00 PM"),
                    _buildTime("07:00 PM"),
                  ],
                ),

                const SizedBox(height: 16),

                // --- Намоиши рӯзи интихобшуда
                if (selectedDay != null && selectedTime != null)
                  Text(
                    "Шумо интихоб кардед: $selectedDay, соати $selectedTime",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
              ],
            ),
          ),

          // --- Қисми поён: ду тугма бо тарҳи якхела (Чат ва Сабти қабул)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: _buildBottomButton(
                    text: "Чат",
                    color: Colors.green, // ранги тугмаи чат (мисли дар тасвир)
                    icon: Icons.chat,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const ChatPage()),//change ///////////////////////////////////////
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildBottomButton(
                    text: "Сабти қабул",
                    color: Colors.blue,
                    icon: Icons.calendar_month,
                    onTap: () {
                      if (selectedDay == null || selectedTime == null) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              "Лутфан рӯз ва соатро интихоб кунед!",
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Шумо ба қабули $selectedDay соати $selectedTime сабт шудед.",
                            ),
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- Виджет барои Рӯз
  Widget _buildDay(String day, String date) {
    final isSelected = selectedDay == "$day $date";
    return GestureDetector(
      onTap: () => setState(() => selectedDay = "$day $date"),
      child: Container(
        width: 60,
        margin: const EdgeInsets.only(right: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              day,
              style: TextStyle(color: isSelected ? Colors.white : Colors.black),
            ),
            Text(
              date,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Виджет барои Соат
  Widget _buildTime(String time) {
    final isSelected = selectedTime == time;
    return GestureDetector(
      onTap: () => setState(() => selectedTime = time),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Colors.blue : Colors.grey.shade300,
          ),
        ),
        child: Text(
          time,
          style: TextStyle(color: isSelected ? Colors.white : Colors.black),
        ),
      ),
    );
  }

  // --- Виджети тугмаи поён
  Widget _buildBottomButton({
    required String text,
    required Color color,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      onPressed: onTap,
      icon: Icon(icon, color: Colors.white),
      label: Text(
        text,
        style: const TextStyle(fontSize: 16, color: Colors.white),
      ),
    );
  }
}

