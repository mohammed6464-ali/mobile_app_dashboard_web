import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  final String currentRoute;

  const Sidebar({super.key, required this.currentRoute});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: const Color(0xFF1F2937),
      child: ListView(
        children: [
          const DrawerHeader(
            child: Text(
              "Wheelzie",
              style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          _buildMenuItem(context, Icons.dashboard, "Dashboard", '/dashboard'),
          _buildMenuItem(context, Icons.book_online, "Bookings", '/bookings'),
          _buildMenuItem(context, Icons.car_rental, "Units", '/units'),
          _buildMenuItem(context, Icons.calendar_today, "Calendar", '/calendar'),
          _buildMenuItem(context, Icons.people, "Clients", '/clients'),
          _buildMenuItem(context, Icons.directions_car, "Drivers", '/drivers'),
          _buildMenuItem(context, Icons.attach_money, "Financials", '/financials'),
          _buildMenuItem(context, Icons.map, "Tracking", '/tracking'),
          _buildMenuItem(context, Icons.message, "Messages", '/messages', showBadge: true),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, IconData icon, String title, String route,
      {bool showBadge = false}) {
    final isSelected = currentRoute == route;
    return ListTile(
      leading: Stack(
        children: [
          Icon(icon, color: isSelected ? Colors.blue : Colors.white),
          if (showBadge)
            const Positioned(
              right: 0,
              top: 0,
              child: CircleAvatar(radius: 4, backgroundColor: Colors.red),
            ),
        ],
      ),
      title: Text(
        title,
        style: TextStyle(color: isSelected ? Colors.blue : Colors.white),
      ),
      onTap: () {
        if (!isSelected) {
          Navigator.pushReplacementNamed(context, route);
        }
      },
    );
  }
}
