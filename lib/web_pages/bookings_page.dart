import 'package:flutter/material.dart';
import 'package:flutter_application_dashboard/web_pages/snackbar_page.dart';


class BookingsPage extends StatelessWidget {
  const BookingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const Sidebar(currentRoute: '/bookings'),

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
                      const Text("Bookings",
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                      Row(
                        children: const [
                          Icon(Icons.search, size: 26),
                          SizedBox(width: 16),
                          Icon(Icons.settings, size: 26),
                          SizedBox(width: 16),
                          Icon(Icons.notifications, size: 26),
                          SizedBox(width: 16),
                          CircleAvatar(
                            backgroundImage:
                                NetworkImage("https://i.pravatar.cc/150?img=5"),
                          ),
                        ],
                      )
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Stats Cards
                  Row(
                    children: const [
                      Expanded(child: StatCard(title: "Upcoming Bookings", value: "145")),
                      SizedBox(width: 12),
                      Expanded(child: StatCard(title: "Pending Bookings", value: "106")),
                      SizedBox(width: 12),
                      Expanded(child: StatCard(title: "Canceled Bookings", value: "86")),
                      SizedBox(width: 12),
                      Expanded(child: StatCard(title: "Completed Bookings", value: "298")),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Table Header
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(
                        width: 250,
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
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.add),
                        label: const Text("Add Booking"),
                      )
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Table
                  Expanded(
                    child: Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: DataTable(
                          columns: const [
                            DataColumn(label: Text("Booking ID")),
                            DataColumn(label: Text("Date")),
                            DataColumn(label: Text("Client")),
                            DataColumn(label: Text("Car")),
                            DataColumn(label: Text("Plan")),
                            DataColumn(label: Text("Period")),
                            DataColumn(label: Text("Driver")),
                            DataColumn(label: Text("Payment")),
                            DataColumn(label: Text("Status")),
                          ],
                          rows: List.generate(10, (index) {
                            return DataRow(
                              cells: [
                                DataCell(Text("BK-WZ100${index + 1}")),
                                DataCell(Text("Aug ${index + 1}, 2028")),
                                DataCell(Text("Client ${index + 1}")),
                                DataCell(Text("Car Model ${index + 1}")),
                                DataCell(Text("${(index + 1) * 2} Days")),
                                DataCell(Text("Aug ${index + 1} - Aug ${index + 2}")),
                                const DataCell(Icon(Icons.check_circle, color: Colors.blue)),
                                DataCell(Text("\$${(index + 1) * 100}")),
                                DataCell(
                                  Chip(
                                    label: Text(index % 3 == 0
                                        ? "Returned"
                                        : index % 2 == 0
                                            ? "Ongoing"
                                            : "Pending"),
                                    backgroundColor: index % 3 == 0
                                        ? Colors.grey[300]
                                        : index % 2 == 0
                                            ? Colors.green[100]
                                            : Colors.orange[100],
                                  ),
                                ),
                              ],
                            );
                          }),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;

  const StatCard({super.key, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
            const SizedBox(height: 8),
            Text(value,
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
