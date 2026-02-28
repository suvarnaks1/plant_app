import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [

          /// 🌿 Background Image
          SizedBox.expand(
            child: Image.asset(
              "assets/back3.jpg",
              fit: BoxFit.cover,
            ),
          ),

          /// 🌿 Soft Overlay
          Container(
            color: Colors.white.withOpacity(0.7),
          ),

          /// 🌿 Main Content
          SingleChildScrollView(
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                  


                    Column(
                      children: [
                        const SizedBox(height: 100),
                        const CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.white,
                          child: CircleAvatar(
                            radius: 50,
                            backgroundImage: NetworkImage(
                              'https://images.unsplash.com/photo-1494790108377-be9c29b29330?q=80&w=300',
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Mia Chen',
                          style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold),
                        ),
                        const Text(
                          'mia.chen@email.com',
                          style: TextStyle(color: Colors.grey),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Flora Enthusiast',
                          style:
                              TextStyle(fontWeight: FontWeight.w500),
                        ),
                        const Text(
                          '18 Plants in Collection',
                          style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),

                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceAround,
                        children: [
                          _statItem('18', 'Total Plants'),
                          _statItem('6/10', 'Care Streak'),
                          _statItem('16', 'Contributions'),
                        ],
                      ),
                      const SizedBox(height: 30),
                      _profileOption(Icons.settings_outlined,
                          'Account Settings'),
                      _profileOption(
                          Icons.notifications_outlined,
                          'Notification Preferences'),
                      _profileOption(Icons.favorite_border,
                          'My Plant Wishlist'),
                      _profileOption(
                          Icons.help_outline, 'Help & Support'),
                      _profileOption(Icons.logout, 'Logout',
                          color: Colors.red),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _statItem(String val, String label) => Column(
        children: [
          Text(val,
              style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold)),
          Text(label,
              style: const TextStyle(
                  color: Colors.grey, fontSize: 12)),
        ],
      );

  static Widget _profileOption(IconData icon, String title,
          {Color color = Colors.black87}) =>
      ListTile(
        leading: Icon(icon, color: color),
        title: Text(title,
            style: TextStyle(
                color: color,
                fontWeight: FontWeight.w500)),
        trailing:
            const Icon(Icons.chevron_right, size: 20),
      );
}

/// ✅ FIXED CLIPPER
class HeaderClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();

    path.lineTo(0, size.height - 80);

    path.quadraticBezierTo(
      size.width / 2,
      size.height,
      size.width,
      size.height - 80,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}