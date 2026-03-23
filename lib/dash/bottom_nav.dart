import 'package:astro_app/add_plant_screen.dart';
import 'package:astro_app/dash/plant_collection.dart';
import 'package:astro_app/dash/profile_screen.dart';
import 'package:flutter/material.dart';


class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() =>
      _PlantCollectionScreenState();
}

class _PlantCollectionScreenState
    extends State<BottomNav> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    PlantCollectionScreen(),
    ProfileScreen()
    // ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F7F2),

      body: _screens[_currentIndex],

      // floatingActionButtonLocation:
      //     FloatingActionButtonLocation.centerFloat,

      // floatingActionButton: _currentIndex == 0
      //     ? FloatingActionButton.extended(
      //         onPressed: () {
      //           Navigator.push(
      //             context,
      //             MaterialPageRoute(
      //                 builder: (context) => const AddPlantScreen()),
      //           );
      //         },
      //         backgroundColor: const Color(0xFF1B7A52),
      //         shape: RoundedRectangleBorder(
      //             borderRadius: BorderRadius.circular(30)),
      //         icon: const Icon(Icons.add, color: Colors.white),
      //         label: const Text('Add New Plant',
      //             style: TextStyle(color: Colors.white)),
      //       )
      //     : null,

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF1B7A52),
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home), label: 'Home'),
        
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}