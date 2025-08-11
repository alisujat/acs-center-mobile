import 'package:blog_app/features/auth/presentation/pages/favourites/favourite.dart';
import 'package:blog_app/features/home/presentation/pages/home.dart';
import 'package:blog_app/features/auth/presentation/pages/notification/notification.dart';
import 'package:blog_app/features/product/presentation/pages/product.dart';
import 'package:blog_app/features/users/presentation/pages/edit.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class BottomNavBarScreen extends StatefulWidget {
  final int? index;
  const BottomNavBarScreen({super.key, this.index});

  @override
  State<BottomNavBarScreen> createState() => _BottomNavScreenState();
}

class _BottomNavScreenState extends State<BottomNavBarScreen> {
  int _currentIndex = 0;

  // Your screen widgets
  final List<Widget> _screens = [
    const HomePage(),
    const ProductScreen(),
    const Favourite(),
    const NotificationPage(),
    const UserEdit(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[widget.index ?? _currentIndex], // Display selected screen
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: widget.index ?? _currentIndex,
        selectedItemColor: Colors.blue, // For selected label/icon
        unselectedItemColor: Colors.white, // For unselected label/icon
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.normal,
        ),
        onTap: (index) => setState(() => _currentIndex = index),
        items: [
          BottomNavigationBarItem(
              icon: const Icon(
                Icons.home,
              ),
              label: 'Home',
              backgroundColor: Theme.of(context).colorScheme.onSecondary),
          const BottomNavigationBarItem(
            icon: Icon(Icons.store),
            label: 'Store',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favourite',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notification',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
