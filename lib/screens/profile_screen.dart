import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff2f2f2),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            /// PROFILE HEADER
            Row(
              children: [
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.red,
                  child: Text(
                    'K',
                    style: TextStyle(color: Colors.white, fontSize: 22),
                  ),
                ),
                const SizedBox(width: 15),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Kailash',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'kailashkiradu@gmail.com',
                      style: TextStyle(color: Colors.grey),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'View Profile',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 25),

            /// SECTION 1
            _menuCard([
              _menuItem(Icons.favorite_border, 'Favourites'),
              _menuItem(Icons.tune, 'Preferences'),
              _menuItem(Icons.directions_bus, 'Transit Preferences'),
              _menuItem(Icons.account_balance_wallet, 'Payment Management'),
            ]),

            const SizedBox(height: 18),

            /// SECTION 2
            _menuCard([
              _menuItem(Icons.share, 'Share with Friends'),
              _menuItem(Icons.route, 'My Rides'),
              _menuItem(Icons.support_agent, 'Help and Support'),
              _menuItem(Icons.verified_user, 'Safety'),
            ]),

            const SizedBox(height: 18),

            /// SECTION 3
            _menuCard([
              _menuItem(Icons.info_outline, 'About Us'),
              _menuItem(Icons.language, 'App Language'),
              _menuItem(Icons.logout, 'Logout'),
            ]),
          ],
        ),
      ),
    );
  }

  static Widget _menuCard(List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(children: children),
    );
  }

  static Widget _menuItem(IconData icon, String title) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: Colors.black87),
          title: Text(title),
          trailing: const Icon(Icons.chevron_right),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
