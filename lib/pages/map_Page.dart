import 'package:flutter/material.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

void main() {
  runApp(const MapPage());
}

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  late YandexMapController mapController;

  final List<Map<String, dynamic>> hospitals = [
    {"name": "Истиқлол", "image": "assets/images/image 55.png", "lat": 38.5731, "lon": 68.7730},
    {"name": "Здоровия", "image": "assets/images/image 55.png", "lat": 38.5760, "lon": 68.7800},
    {"name": "Беморхонаи сираёти", "image": "assets/images/image 55.png", "lat": 38.5700, "lon": 68.7700},
    {"name": "Истиқлол 2", "image": "assets/images/image 55.png", "lat": 38.5740, "lon": 68.7750},
  ];

  List<MapObject> mapObjects = [];

  @override
  void initState() {
    super.initState();
    _initMapObjects();
  }

  Future<void> _initMapObjects() async {
    final BitmapDescriptor icon = await BitmapDescriptor.fromAssetImage('assets/images/marker.png');

    mapObjects = hospitals.map((hospital) {
      return PlacemarkMapObject(
        mapId: MapObjectId(hospital["name"]),
        point: Point(latitude: hospital["lat"], longitude: hospital["lon"]),
        icon: PlacemarkIcon.single(
          PlacemarkIconStyle(
            image: icon,
            scale: 0.2,
          ),
        ),
      );
    }).toList();

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text("Локатсия", style: TextStyle(color: Colors.black)),
          backgroundColor: Colors.white,
          elevation: 0,
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 12),
              child: Icon(Icons.search, color: Colors.black),
            )
          ],
        ),
        body: Column(
          children: [
            SizedBox(
              height: 300,
              child: YandexMap(
                // mapObjects: mapObjects,
                // onMapCreated: (controller) async {
                //   mapController = controller;
                //   await controller.moveCamera(
                //     CameraUpdate.newCameraPosition(
                //       const CameraPosition(
                //         target: Point(latitude: 38.5731, longitude: 68.7730),
                //         zoom: 13,
                //       ),
                //     ),
                //   );
                // },
              ),
            ),
            // Expanded(
            //   child: ListView.builder(
            //     itemCount: hospitals.length,
            //     itemBuilder: (context, index) {
            //       final hospital = hospitals[index];
            //       return ListTile(
            //         leading: Image.asset(
            //           hospital["image"],
            //           width: 40,
            //           height: 40,
            //           fit: BoxFit.cover,
            //         ),
            //         title: Text(hospital["name"]),
            //         onTap: () {
            //           mapController.moveCamera(
            //             CameraUpdate.newCameraPosition(
            //               CameraPosition(
            //                 target: Point(latitude: hospital["lat"], longitude: hospital["lon"]),
            //                 zoom: 15,
            //               ),
            //             ),
            //           );
            //         },
            //       );
            //     },
            //   ),
            // ),
          
          ],
        ),
      ),
    );
  }
}
