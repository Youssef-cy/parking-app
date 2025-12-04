import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:gggg/screens/Booking%20Progress.dart';
import 'package:gggg/screens/Home.dart';
import 'package:latlong2/latlong.dart';

class ParkingMap extends StatefulWidget {
  const ParkingMap({super.key});

  @override
  State<ParkingMap> createState() => _ParkingMapState();
}

class _ParkingMapState extends State<ParkingMap> {
  void showParkingDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              color: Colors.white,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                const Text(
                  "Book your car",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
                ),
                const Text(
                  "Parking",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text("Zone", style: TextStyle(color: Colors.grey)),
                          SizedBox(height: 5),
                          Text("A-013", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                          SizedBox(height: 15),
                          Text("Time Slot", style: TextStyle(color: Colors.grey)),
                          Text("10:02 PM - 12:20 AM"),
                        ],
                      ),
                      const Spacer(),
                      const Icon(Icons.location_on, size: 40, color: Colors.black),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () {Navigator.push(context, MaterialPageRoute(builder: (context)=>BookingPage()));},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.yellow,
                    foregroundColor: Colors.black,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Text("Start Booking", style: TextStyle(fontSize: 18)),
                )
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // FULL SCREEN MAP
          FlutterMap(
            options: MapOptions(
              initialCenter: LatLng(30.0444, 31.2357),
              initialZoom: 13,
            ),
            children: [
              TileLayer(
                urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                userAgentPackageName: "com.youssef.parkingapp",
                tileProvider: NetworkTileProvider(
                  headers: {'User-Agent': 'youssef-parking-app-1.0'},
                ),
              ),

              GestureDetector(
                onTap: () {

                },
                child: MarkerLayer(
                  markers: [
                    Marker(
                      width: 40,
                      height: 40,
                      point: LatLng(30.045, 31.236),
                      child: GestureDetector(
                        onTap: () {
                          showParkingDialog(context);
                        },
                        child: const Icon(
                          Icons.location_pin,
                          size: 40,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    Marker(
                      width: 40,
                      height: 40,
                      point: LatLng(30.048, 31.238),
                      child: GestureDetector(
                        onTap: () {
                          showParkingDialog(context);
                        },
                        child: const Icon(
                          Icons.location_pin,
                          size: 40,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ],
                ),

              ),
            ],
          ),

          // BACK BUTTON
          Positioned(
            top: 50,
            left: 20,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(15),
              ),
              child: IconButton(
                icon: const Icon(Icons.arrow_back, color: Colors.white),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
