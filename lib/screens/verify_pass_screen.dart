import 'package:flutter/material.dart';
import 'package:camera/camera.dart';

class VerifyPassScreen extends StatefulWidget {
  const VerifyPassScreen({super.key});

  @override
  State<VerifyPassScreen> createState() => _VerifyPassScreenState();
}

class _VerifyPassScreenState extends State<VerifyPassScreen>
    with SingleTickerProviderStateMixin {
  bool showCamera = false;
  CameraController? cameraController;
  late AnimationController scanController;
  late Animation<double> scanAnimation;

  @override
  void initState() {
    super.initState();

    scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    scanAnimation = Tween<double>(begin: 0, end: 200).animate(scanController);
  }

  Future<void> startCamera() async {
    if (showCamera && cameraController != null) {
      return;
    }

    final cameras = await availableCameras();
    if (cameras.isEmpty) {
      return;
    }

    final controller = CameraController(cameras.first, ResolutionPreset.medium);

    await controller.initialize();

    if (!mounted) {
      await controller.dispose();
      return;
    }

    setState(() {
      cameraController = controller;
      showCamera = true;
    });
  }

  @override
  void dispose() {
    scanController.dispose();
    cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          showCamera && cameraController != null
              ? CameraPreview(cameraController!)
              : Container(
                  color: Colors.black,
                  child: const Center(
                    child: Text(
                      'Loading camera...',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ),
                ),
          if (showCamera && cameraController != null)
            Positioned.fill(
              child: Center(
                child: SizedBox(
                  width: 250,
                  height: 200,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CustomPaint(painter: ScanOverlayPainter()),
                      ),
                      AnimatedBuilder(
                        animation: scanAnimation,
                        builder: (context, child) {
                          return Positioned(
                            top: scanAnimation.value,
                            left: 0,
                            right: 0,
                            child: Container(
                              height: 2,
                              color: Colors.greenAccent,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          Positioned(
            top: 80,
            left: 20,
            right: 20,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.arrow_back),
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: startCamera,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.qr_code_scanner),
                        SizedBox(width: 6),
                        Text('Scan QR'),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
          DraggableScrollableSheet(
            initialChildSize: 0.6,
            minChildSize: 0.6,
            maxChildSize: 0.9,
            builder: (context, scrollController) {
              return Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color(0xfff2f2f2),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 80,
                          height: 45,
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.grey),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 30,
                                  height: 30,
                                  color: Colors.grey.shade300,
                                ),
                                const SizedBox(width: 8),
                                const Expanded(
                                  child: Text(
                                    'தெய்வத்தான் ஆகா தெனினும் முயற்சிதன்\nமெய்வருத்தக் கூலி தரும்',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: List.generate(5, (index) {
                        return Container(
                          width: 45,
                          height: 45,
                          alignment: Alignment.center,
                          decoration: const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Colors.grey, width: 3),
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      height: 50,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade400,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: const Center(
                        child: Text(
                          'Activate Pass  >>',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text('J', style: TextStyle(fontSize: 22)),
                        Text('K', style: TextStyle(fontSize: 22)),
                        Text('I', style: TextStyle(fontSize: 22)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Expanded(
                      child: GridView.count(
                        controller: scrollController,
                        crossAxisCount: 3,
                        children: const [
                          KeyPad('1'),
                          KeyPad('2'),
                          KeyPad('3'),
                          KeyPad('4'),
                          KeyPad('5'),
                          KeyPad('6'),
                          KeyPad('7'),
                          KeyPad('8'),
                          KeyPad('9'),
                          KeyPad('S'),
                          KeyPad('0'),
                          KeyPad('⌫'),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class KeyPad extends StatelessWidget {
  final String text;

  const KeyPad(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 70,
        height: 60,
        alignment: Alignment.center,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w500,
            color: Colors.black54,
          ),
        ),
      ),
    );
  }
}

class ScanOverlayPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white70
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    const corner = 40.0;

    canvas.drawLine(const Offset(0, 0), const Offset(corner, 0), paint);
    canvas.drawLine(const Offset(0, 0), const Offset(0, corner), paint);

    canvas.drawLine(
      Offset(size.width, 0),
      Offset(size.width - corner, 0),
      paint,
    );
    canvas.drawLine(Offset(size.width, 0), Offset(size.width, corner), paint);

    canvas.drawLine(Offset(0, size.height), Offset(corner, size.height), paint);
    canvas.drawLine(
      Offset(0, size.height),
      Offset(0, size.height - corner),
      paint,
    );

    canvas.drawLine(
      Offset(size.width, size.height),
      Offset(size.width - corner, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, size.height),
      Offset(size.width, size.height - corner),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
