import 'package:flutter/material.dart';
import 'package:flutter_hotel_app/pages/Booking.dart';
import 'package:flutter_hotel_app/pages/Profile.dart';
import 'package:flutter_hotel_app/pages/home_dot.dart';
import 'package:flutter_hotel_app/pages/wallet.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';

class Bottomnav extends StatefulWidget {
  const Bottomnav({super.key});

  @override
  State<Bottomnav> createState() => _BottomnavState();
}

class _BottomnavState extends State<Bottomnav> {
  late List<Widget> pages;
  late HomeDot homeDot;
  late Boocking boocking;
  late Walley walley;
  late Profile profile;

  int curentTabIndex = 0;
  @override
  void initState() {
    homeDot = HomeDot();
    boocking = Boocking();
    walley = Walley();
    profile = Profile();

    pages = [homeDot, boocking, walley, profile];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 70,

        backgroundColor: Colors.white,
        color: const Color.fromARGB(255, 0, 0, 0),
        animationDuration: const Duration(milliseconds: 500),
        onTap: (int index) {
          setState(() {
            curentTabIndex = index;
          });
        },
        items: [
          Icon(Icons.home, size: 30, color: Colors.white),
          Icon(Icons.shopping_bag, size: 30, color: Colors.white),
          Icon(Icons.wallet, size: 30, color: Colors.white),
          Icon(Icons.person, size: 30, color: Colors.white),
        ],
      ),

      body: pages[curentTabIndex],
    );
  }
}
