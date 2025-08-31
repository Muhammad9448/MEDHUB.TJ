import 'package:flutter/material.dart';

class TopClinicsPage extends StatefulWidget {
  const TopClinicsPage({super.key});

  @override
  State<TopClinicsPage> createState() => _TopClinicsPageState();
}

class _TopClinicsPageState extends State<TopClinicsPage> {
  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> clinics = [
      {
        "name": "Клиника Истиқлол",
        "speciality": "Умумӣ",
        "image": "assets/images/image 55.png",
        "distance": "800м дур",
        "rating": "4.7",
      },
      {
        "name": "Здоровия",
        "speciality": "Педиатрия",
        "image": "assets/images/image 55.png",
        "distance": "1.2км дур",
        "rating": "4.9",
      },
      {
        "name": "Беморхонаи Сираёти",
        "speciality": "Кардиология",
        "image": "assets/images/image 55.png",
        "distance": "2км дур",
        "rating": "4.8",
      },
      {
        "name": "Клиника Тандурустӣ",
        "speciality": "Ортопедия",
        "image": "assets/images/image 55.png",
        "distance": "3км дур",
        "rating": "4.6",
      },
      {
        "name": "Здоровая оила",
        "speciality": "Гинекология",
        "image": "assets/images/image 55.png",
        "distance": "1.8км дур",
        "rating": "4.7",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white, 
      appBar: AppBar(
        title: const Text("ТОП Клиникаҳо"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: clinics.length,
        itemBuilder: (context, index) {
          final clinic = clinics[index];
          return Card(
            color: Colors.white, 
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            margin: const EdgeInsets.symmetric(vertical: 8),
            child: ListTile(
              contentPadding: const EdgeInsets.all(10),
              leading: CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(clinic["image"]!),
              ),
              title: Text(
                clinic["name"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(clinic["speciality"]!),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.blue, size: 16),
                      const SizedBox(width: 4),
                      Text(clinic["rating"]!),
                      const SizedBox(width: 10),
                      const Icon(
                        Icons.location_on,
                        color: Colors.grey,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      Text(clinic["distance"]!),
                    ],
                  ),
                ],
              ),
              onTap: () {},
            ),
          );
        },
      ),
    );
  }
}
