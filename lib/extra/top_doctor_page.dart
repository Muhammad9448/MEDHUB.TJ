import 'package:flutter/material.dart';
import 'package:login_medhub/extra/deteil_page.dart';

class TopDoctorsPage extends StatefulWidget {
  const TopDoctorsPage({super.key});

  @override
  State<TopDoctorsPage> createState() => _TopDoctorsPageState();
}

class _TopDoctorsPageState extends State<TopDoctorsPage> {
  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> doctors = [
      {
        "name": "Др. Marcus Horizon",
        "speciality": "Кардиолог",
        "image": "assets/images/Image (1).png",
      },
      {
        "name": "Др. Maria Elena",
        "speciality": "Равоншинос",
        "image": "assets/images/Image (1).png",
      },
      {
        "name": "Др. Stefi Jessi",
        "speciality": "Ортопед",
        "image": "assets/images/Image (1).png",
      },
      {
        "name": "Др. Gerty Cori",
        "speciality": "Ортопед",
        "image": "assets/images/Image (1).png",
      },
      {
        "name": "Др. Diandra",
        "speciality": "Ортопед",
        "image": "assets/images/Image (1).png",
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("ТОП Духтурҳо"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: doctors.length,
        itemBuilder: (context, index) {
          final doctor = doctors[index];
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
                backgroundImage: AssetImage(doctor["image"]!),
              ),
              title: Text(
                doctor["name"]!,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(doctor["speciality"]!),
                  const SizedBox(height: 5),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.blue, size: 16),
                      SizedBox(width: 4),
                      Text("4.7"),
                      SizedBox(width: 10),
                      Icon(Icons.location_on, color: Colors.grey, size: 16),
                      SizedBox(width: 4),
                      Text("800м дур"),
                    ],
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DoctorDetailPage(),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
