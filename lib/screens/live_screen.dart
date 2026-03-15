import 'package:flutter/material.dart';

class LiveScreen extends StatelessWidget {
  const LiveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 40),

            /// TRANSPORT ILLUSTRATION
            const Expanded(
              child: Center(
                child: Icon(
                  Icons.directions_bus_rounded,
                  size: 160,
                  color: Color(0xffDDDDDD),
                ),
              ),
            ),

            /// MESSAGE
            const Padding(
              padding: EdgeInsets.only(bottom: 120),
              child: Text(
                "You don't have any\nactive journey now!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
