import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_application_dashboard/web_pages/snackbar_page.dart';


class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const Sidebar(currentRoute: '/dashboard'),

          // ✅ Main Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Left Side (Charts + Table)
                  Expanded(
                    flex: 3,
                    child: ListView(
                      children: [
                        // Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text("Dashboard",
                                style: TextStyle(
                                    fontSize: 26, fontWeight: FontWeight.bold)),
                            Row(
                              children: const [
                                Icon(Icons.search, size: 26),
                                SizedBox(width: 16),
                                Icon(Icons.settings, size: 26),
                                SizedBox(width: 16),
                                Icon(Icons.notifications, size: 26),
                                SizedBox(width: 16),
                                CircleAvatar(
                                  backgroundImage: NetworkImage(
                                      "https://i.pravatar.cc/150?img=7"),
                                ),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Stats Cards
                        Row(
                          children: const [
                            Expanded(child: StatCard(title: "Total Revenue", value: "\$8,450")),
                            SizedBox(width: 12),
                            Expanded(child: StatCard(title: "New Bookings", value: "386")),
                            SizedBox(width: 12),
                            Expanded(child: StatCard(title: "Rented Cars", value: "214 Unit")),
                            SizedBox(width: 12),
                            Expanded(child: StatCard(title: "Available Cars", value: "89 Unit")),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Earnings Line Chart
                        _buildLineChart(),
                        const SizedBox(height: 20),

                        // Bookings Overview Bar Chart
                        _buildBarChart(),
                        const SizedBox(height: 20),

                        // Car Bookings Table
                        _buildBookingsTable(),
                      ],
                    ),
                  ),

                  const SizedBox(width: 20),

                  // 🔹 Right Side (Pie + Lists)
                  Expanded(
                    flex: 1,
                    child: ListView(
                      children: [
                        // Rent Status Pie Chart
                        _buildPieChart(),
                        const SizedBox(height: 20),

                        // Reminders
                        Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            children: const [
                              ListTile(title: Text("Reminders")),
                              ListTile(title: Text("Inspect and service fleet vehicles")),
                              ListTile(title: Text("Update rental pricing")),
                              ListTile(title: Text("Review customer feedback")),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Car Types
                        Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            children: const [
                              ListTile(title: Text("Car Types")),
                              ListTile(title: Text("Sedan"), trailing: Text("30%")),
                              ListTile(title: Text("SUV"), trailing: Text("25%")),
                              ListTile(title: Text("Hatchback"), trailing: Text("20%")),
                              ListTile(title: Text("Convertible"), trailing: Text("10%")),
                              ListTile(title: Text("Truck"), trailing: Text("10%")),
                              ListTile(title: Text("Minivan"), trailing: Text("5%")),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Recent Activity
                        Card(
                          elevation: 2,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          child: Column(
                            children: const [
                              ListTile(title: Text("Recent Activity")),
                              ListTile(
                                  title: Text("Alice Johnson booked Toyota Corolla")),
                              ListTile(
                                  title: Text("Bob Smith booked Honda Civic")),
                              ListTile(
                                  title: Text("Charlie Davis rented Ford Focus")),
                              ListTile(
                                  title: Text("Diana returned Chevrolet Malibu")),
                            ],
                          ),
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

  // 🔹 Line Chart
  Widget _buildLineChart() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        height: 250,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: LineChart(
            LineChartData(
              titlesData: FlTitlesData(show: true),
              gridData: FlGridData(show: true),
              borderData: FlBorderData(show: true),
              lineBarsData: [
                LineChartBarData(
                  isCurved: true,
                  spots: const [
                    FlSpot(0, 2),
                    FlSpot(1, 3),
                    FlSpot(2, 4),
                    FlSpot(3, 3.5),
                    FlSpot(4, 5),
                    FlSpot(5, 4),
                    FlSpot(6, 6),
                  ],
                  dotData: FlDotData(show: false),
                  color: Colors.blue,
                  belowBarData: BarAreaData(
                      show: true, color: Colors.blueAccent.withOpacity(0.2)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Bar Chart
  Widget _buildBarChart() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        height: 250,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: BarChart(
            BarChartData(
              borderData: FlBorderData(show: false),
              barGroups: List.generate(
                12,
                (index) => BarChartGroupData(
                  x: index,
                  barRods: [
                    BarChartRodData(
                      toY: (index == 5) ? 10 : 6,
                      color: (index == 5) ? Colors.red : Colors.blue,
                      width: 20,
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // 🔹 Pie Chart
  Widget _buildPieChart() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        height: 200,
        child: PieChart(
          PieChartData(
            sections: [
              PieChartSectionData(value: 56, color: Colors.green, title: "Hired"),
              PieChartSectionData(value: 24, color: Colors.orange, title: "Pending"),
              PieChartSectionData(value: 18, color: Colors.red, title: "Cancelled"),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 Bookings Table
  Widget _buildBookingsTable() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: SizedBox(
        height: 300,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: DataTable(
            columns: const [
              DataColumn(label: Text("Booking ID")),
              DataColumn(label: Text("Date")),
              DataColumn(label: Text("Client")),
              DataColumn(label: Text("Car")),
              DataColumn(label: Text("Plan")),
              DataColumn(label: Text("Payment")),
              DataColumn(label: Text("Status")),
            ],
            rows: List.generate(5, (index) {
              return DataRow(
                cells: [
                  DataCell(Text("BK-WT100${index + 1}")),
                  DataCell(Text("Aug ${index + 1}, 2028")),
                  DataCell(Text("Client ${index + 1}")),
                  DataCell(Text("Car ${index + 1}")),
                  DataCell(Text("${(index + 1) * 2} Days")),
                  DataCell(Text("\$${(index + 1) * 100}")),
                  DataCell(Text(index % 2 == 0 ? "Ongoing" : "Returned")),
                ],
              );
            }),
          ),
        ),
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
