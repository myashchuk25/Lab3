import 'package:flutter/material.dart';
import 'pages/loading_screen.dart';
import 'pages/home_page.dart';
import 'pages/contacts.dart';
import 'pages/about.dart';
import 'pages/booking.dart';
import 'pages/profile.dart';
import 'Pages/detail_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Лабораторна',
      // home: const LoadingScreen(), 
      // home: const HomePage(),
      // home: const AboutUsPage(),
      // home: const BookingPage(),
      // home: const ContactsPage(), 
      // home: const ProfilePage(),
      // home: const BookingDetailPage(), 
    );
  }
}