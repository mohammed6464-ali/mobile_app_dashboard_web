// lib/main.dart
// ignore_for_file: unused_shown_name

import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:flutter_application_dashboard/mobile_page/home_page.dart';
// flutter run -d chrome

// ===== صفحات الويب =====
import 'package:flutter_application_dashboard/web_pages/bookings_page.dart';
import 'package:flutter_application_dashboard/web_pages/dashboard_page.dart';
import 'package:flutter_application_dashboard/web_pages/units_page.dart';

// ===== صفحات الموبايل (غيّرها لصفحاتك الحقيقية) =====
// مثال مبدئي عشان يبني بدون أخطاء
// لو عندك صفحاتك فعليًا (Home/Login/...)
// استبدل MobileHomePage بصفحتك
// import 'package:your_app/mobile_pages/home_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const AppSelector());
}

class AppSelector extends StatelessWidget {
  const AppSelector({super.key});

  @override
  Widget build(BuildContext context) {
    // Web => يشغّل نسخة الويب، غير كده (Android/iOS/Desktop) => نسخة الموبايل
    if (kIsWeb) {
      return const MyWebApp();
    } else {
      return const MyMobileApp();
    }
  }
}

// ================= Web App =================
class MyWebApp extends StatelessWidget {
  const MyWebApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/dashboard',
      routes: {
        '/dashboard': (_) => const DashboardPage(),
        '/bookings': (_) => const BookingsPage(),
        '/units': (_) => const UnitsPage(),
      },
    );
  }
}

// ================= Mobile App =================
class MyMobileApp extends StatelessWidget {
  const MyMobileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MobileHomePage(), // ← غيّرها لصفحة البداية عندك
      routes: {
        // '/login': (_) => const LoginPage(),
        // ضيف باقي Routes الموبايل هنا
      },
    );
  }
}

