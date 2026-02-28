import 'package:flutter/material.dart';

class AddPlantScreen extends StatelessWidget {
  const AddPlantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: const Text(
          'Add New Plant',
          style: TextStyle(
              color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      extendBodyBehindAppBar: true,

      body: Stack(
        children: [

          /// 🌿 Background Image
          SizedBox.expand(
            child: Image.asset(
              "assets/back2.png",
              fit: BoxFit.cover,
            ),
          ),

          /// 🌿 Light overlay
          Container(
            color: Colors.white.withOpacity(0.7),
          ),

          /// 🌿 Main Content
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 120, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                /// Image Upload Placeholder
                GestureDetector(
                  onTap: () => print("Open Gallery/Camera"),
                  child: Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: Colors.green.withOpacity(0.3),
                          width: 2),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Icon(Icons.camera_alt_outlined,
                            size: 50, color: Colors.green),
                        SizedBox(height: 10),
                        Text(
                          'Upload Plant Photo',
                          style: TextStyle(
                              color: Colors.green,
                              fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                const Text('Plant Name',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                _buildTextField('e.g. Monstera Deliciosa'),

                const SizedBox(height: 20),

                const Text('Location',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                _buildTextField('e.g. Living Room'),

                const SizedBox(height: 20),

                const Text('Watering Frequency',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 10),
                _buildTextField('e.g. Every 7 days'),

                const SizedBox(height: 40),

                /// Save Button
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1B7A52),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15)),
                    ),
                    child: const Text(
                      'Save Plant',
                      style: TextStyle(
                          fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildTextField(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}