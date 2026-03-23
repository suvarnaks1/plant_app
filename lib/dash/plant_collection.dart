import 'package:flutter/material.dart';


class PlantCollectionScreen extends StatelessWidget {
  const PlantCollectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F7F2),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              const Text(
                'My Plant Collection',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
            
              const SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4, 
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.75,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                ),
                itemBuilder: (context, index) {
                  return const PlantCard();
                },
              ),
            //  const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      // floatingActionButton: FloatingActionButton.extended(
      //   onPressed: () {},
      //   backgroundColor: const Color(0xFF1B7A52),
      //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
      //   icon: const Icon(Icons.add, color: Colors.white),
      //   label: const Text('Add New Plant', style: TextStyle(color: Colors.white)),
      // ),
  
    );
  }
}

class PlantCard extends StatelessWidget {
  const PlantCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Container(
                  margin: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    image: const DecorationImage(
                      // Using a NetworkImage here so you can see it work immediately
                      // Change back to AssetImage('assets/plant1.png') for your local files
                      image: NetworkImage('https://images.unsplash.com/photo-1545241047-6083a3684587?q=80&w=500'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                // Tiny icon badge like in your UI
                Positioned(
                  bottom: 12,
                  right: 12,
                  child: CircleAvatar(
                    radius: 12,
                    backgroundColor: Colors.green[50],
                    child: const Icon(Icons.eco, size: 14, color: Colors.green),
                  ),
                )
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Monstera',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.location_on, size: 12, color: Colors.grey),
                    Text(' Living Room', style: TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.check_circle, size: 12, color: Colors.green),
                    Text(' Thriving', style: TextStyle(color: Colors.green, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}