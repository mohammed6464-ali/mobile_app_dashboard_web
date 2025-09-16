import 'package:flutter/material.dart';
import 'package:flutter_application_dashboard/web_pages/snackbar_page.dart';


class UnitsPage extends StatelessWidget {
  const UnitsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const Sidebar(currentRoute: '/units'),

          // ✅ Main Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text("Units",
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.search, size: 26),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.settings, size: 26),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.notifications, size: 26),
                          ),
                          const SizedBox(width: 16),
                          const CircleAvatar(
                            backgroundImage: NetworkImage("assets/img/profile.png"),
                          ),
                          const SizedBox(width: 16),
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 54, 158, 244),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            ),
                            onPressed: () {},
                            icon: const Icon(Icons.add,color: Colors.white,),
                            label: const Text("Add Unit",style: TextStyle(color: Colors.white),),
                          )
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Search + Filters
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Search client name, car, etc",
                            prefixIcon: const Icon(Icons.search),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            isDense: true,
                            contentPadding: const EdgeInsets.all(10),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      DropdownButton<String>(
                        hint: const Text("Car Type"),
                        items: ["Sedan", "SUV", "Hatchback"].map((e) {
                          return DropdownMenuItem(value: e, child: Text(e));
                        }).toList(),
                        onChanged: (val) {},
                      ),
                      const SizedBox(width: 16),
                      DropdownButton<String>(
                        hint: const Text("Status"),
                        items: ["Available", "Maintenance", "Unavailable"].map((e) {
                          return DropdownMenuItem(value: e, child: Text(e));
                        }).toList(),
                        onChanged: (val) {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Car Units List
                  Expanded(
                    child: ListView(
                      children: const [
                        CarUnitCard(
                          image: "assets/img/porche2.png",
                          name: "Aston Martin",
                          status: "Available",
                          units: "3 Unit",
                          transmission: "Automatic",
                          capacity: "2 seats",
                          price: "\$130/days",
                        ),
                        CarUnitCard(
                          image: "assets/img/car5.png",
                          name: "Hyundai Sonata",
                          status: "Available",
                          units: "8 Unit",
                          transmission: "Manual",
                          capacity: "5 seats",
                          price: "\$45/days",
                        ),
                        CarUnitCard(
                          image: "assets/img/car6.png",
                          name: "Nissan Ariya",
                          status: "Available",
                          units: "10 Unit",
                          transmission: "Automatic",
                          capacity: "5 seats",
                          price: "\$55/days",
                        ),
                        CarUnitCard(
                          image: "assets/img/car8.png",
                          name: "Range Rover Velar",
                          status: "Maintenance",
                          units: "",
                          transmission: "Automatic",
                          capacity: "5 seats",
                          price: "\$60/days",
                        ),
                        CarUnitCard(
                          image: "assets/img/jetour_dashing.webp",
                          name: "BMW LX3",
                          status: "Available",
                          units: "4 Unit",
                          transmission: "Automatic",
                          capacity: "7 seats",
                          price: "\$120/days",
                        ),
                        CarUnitCard(
                          image: "assets/img/masirati.png",
                          name: "Audi Q7",
                          status: "Unavailable",
                          units: "",
                          transmission: "Automatic",
                          capacity: "7 seats",
                          price: "\$130/days",
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
class CarUnitCard extends StatelessWidget {
  final String image;
  final String name;
  final String status;
  final String units;
  final String transmission;
  final String capacity;
  final String price;

  const CarUnitCard({
    super.key,
    required this.image,
    required this.name,
    required this.status,
    required this.units,
    required this.transmission,
    required this.capacity,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 الصف الأساسي (الصورة + التفاصيل + السعر + زرار Select)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ✅ صورة السيارة
                Image.asset(image, width: 120, fit: BoxFit.cover),
                const SizedBox(width: 16),

                // 🔹 تفاصيل العربية
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Chip(
                            label: Text(status),
                            backgroundColor: status == "Available"
                                ? Colors.green[100]
                                : status == "Maintenance"
                                    ? Colors.orange[100]
                                    : Colors.grey[300],
                          ),
                          if (units.isNotEmpty)
                            Padding(
                              padding: const EdgeInsets.only(left: 8),
                              child: Chip(
                                label: Text(units),
                                backgroundColor: Colors.blue[100],
                              ),
                            )
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.settings, size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text("Transmission: $transmission"),
                          const SizedBox(width: 20),
                          const Icon(Icons.airline_seat_recline_normal,
                              size: 16, color: Colors.grey),
                          const SizedBox(width: 4),
                          Text("Capacity: $capacity"),
                        ],
                      )
                    ],
                  ),
                ),

                // 🔹 السعر + زرار Select
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(price,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.red)),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(255, 54, 158, 244),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 12),
                      ),
                      child: const Text(
                        "Select",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 12),

            // 🔹 صف الأزرار (Edit / Delete) في آخر الكارت من ناحية اليمين
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(onPressed: () {}, child: const Text("Edit")),
                const SizedBox(width: 8),
                OutlinedButton(onPressed: () {}, child: const Text("Delete")),
              ],
            )
          ],
        ),
      ),
    );
  }
}
