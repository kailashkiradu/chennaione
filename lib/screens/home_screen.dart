import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool tracking = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// MAP BACKGROUND PLACEHOLDER
          /// (google_maps_flutter supports Android/iOS/Web only;
          ///  replace this Container with GoogleMap() when building for mobile)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xff8DB87A), Color(0xff6aaa64)],
              ),
            ),
            child: CustomPaint(
              painter: _MapGridPainter(),
              child: const SizedBox.expand(),
            ),
          ),

          /// BUS TRACKING BAR
          Positioned(
            top: 120,
            left: 20,
            right: 20,
            child: Container(
              height: 52,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(35),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 10,
                    color: Colors.black.withOpacity(.3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.directions_bus, color: Colors.white),
                  const SizedBox(width: 10),
                  const Text(
                    'Bus Tracking live',
                      style: TextStyle(color: Colors.white, fontSize: 15),
                  ),
                  const Spacer(),
                  Switch(
                    value: tracking,
                      activeColor: Colors.blue,
                    onChanged: (v) => setState(() => tracking = v),
                  ),
                ],
              ),
            ),
          ),

          /// BOTTOM SWIPE PANEL
          DraggableScrollableSheet(
            initialChildSize: .47,
            minChildSize: .47,
            maxChildSize: .85,
            builder: (context, controller) {
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                decoration: const BoxDecoration(
                  color: Color(0xffF3F3F3),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: ListView(
                  controller: controller,
                  children: [
                    const SizedBox(height: 10),
                    /// DRAG HANDLE
                    Center(
                      child: Container(
                        width: 45,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade400,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// PLAN JOURNEY GRADIENT CARD
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        gradient: const LinearGradient(
                          colors: [Color(0xffFF512F), Color(0xffDD2476)],
                        ),
                      ),
                      child: const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '→ Plan your journey',
                            style: TextStyle(color: Colors.white, fontSize: 14),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Where would you like to go?',
                            style: TextStyle(
                              color: Colors.white,
                                fontSize: 19,
                                fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// TRANSPORT ICONS
                    Container(
               padding: const EdgeInsets.symmetric(vertical: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          TransportIcon(
                            icon: Icons.directions_bus,
                            label: 'Bus',
                            color: Color(0xffF7D774),
                          ),
                          TransportIcon(
                            icon: Icons.train,
                            label: 'Train',
                            color: Color(0xffA4D6A7),
                          ),
                          TransportIcon(
                            icon: Icons.subway,
                            label: 'Metro',
                            color: Color(0xffA9D5F2),
                          ),
                          TransportIcon(
                            icon: Icons.phone,
                            label: 'Passes',
                            color: Color(0xffB39DDB),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    /// PREMIUM BUS CARD
                    Container(
               height: 115,
               padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(Icons.directions_bus, color: Colors.amber),
                                SizedBox(height: 6),
                                Text(
                                  'Reserve\npremium bus\nAbout Us',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          _premiumBus('P91'),
                          const SizedBox(width: 12),
                          _premiumBus('P570S'),
                        ],
                      ),
                    ),

                    const SizedBox(height: 50),
                  ],
                ),
              );
            },
          ),

          /// BUS QR FLOATING BUTTON
          Positioned(
            bottom: 110,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                width: 75,
                height: 75,
                decoration: BoxDecoration(
                  color: const Color(0xff2C7BE5),
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      blurRadius: 10,
                      color: Colors.black.withOpacity(.25),
                    ),
                  ],
                ),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.qr_code_scanner, color: Colors.white),
                      const SizedBox(height: 4),
                    Text(
                      'BUS QR',
                        style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _premiumBus(String number) {
    return Container(
      width: 80,
        height: 65,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            number,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Text('PREMIUM', style: TextStyle(fontSize: 11)),
        ],
      ),
    );
  }
}

/// TRANSPORT ICON WIDGET
class TransportIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const TransportIcon({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 55,
          width: 55,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          child: Icon(icon, size: 24),
        ),
        const SizedBox(height: 6),
        Text(label),
      ],
    );
  }
}

/// Simulates map road lines on the background placeholder
class _MapGridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..strokeWidth = 1.2;

    for (double x = 0; x < size.width; x += 55) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 55) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    final roadPaint = Paint()
      ..color = Colors.white.withOpacity(0.32)
      ..strokeWidth = 7;
    canvas.drawLine(
      Offset(size.width * 0.28, 0),
      Offset(size.width * 0.52, size.height),
      roadPaint,
    );
    canvas.drawLine(
      Offset(0, size.height * 0.38),
      Offset(size.width, size.height * 0.52),
      roadPaint,
    );
    canvas.drawLine(
      Offset(size.width * 0.7, 0),
      Offset(size.width * 0.85, size.height * 0.6),
      roadPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
