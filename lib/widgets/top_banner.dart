import 'package:flutter/material.dart';
import 'dart:math' as math;

class TopBannerWidget extends StatelessWidget {
  const TopBannerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isMobile = screenWidth < 650;
    final bool isTablet = screenWidth >= 650 && screenWidth < 1200;

    return Container(
      width: double.infinity,
      constraints: BoxConstraints(
        minHeight: isMobile ? 210 : 185,
        maxHeight: isMobile ? 240 : 200,
      ),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF4D3E97),
            Color(0xFF814197),
            Color(0xFFC75587),
            Color(0xFFE58F72),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      clipBehavior: Clip.hardEdge,
      child: Stack(
        children: [
          // Background 3D Abstract Geometric Shapes Decoration
          Positioned(
            right: 0,
            top: 0,
            bottom: 0,
            width: isMobile 
                ? screenWidth * 0.4 
                : isTablet 
                    ? 280 
                    : 360,
            child: _ShapesDecoration(),
          ),

          // Typography Content Box
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: isMobile ? 20 : 28,
              vertical: isMobile ? 14 : 20,
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SizedBox(
                  width: isMobile ? constraints.maxWidth * 0.65 : constraints.maxWidth * 0.55,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'ETHEREUM 2.0',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Top Rating\nProject',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 26, 
                              fontWeight: FontWeight.w800,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Trending project and high rating\nProject Created by team.',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.8),
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              height: 1.35,
                            ),
                          ),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: () {},
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1A1A2E),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Learn More.',
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ShapesDecoration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _ShapesPainter());
  }
}

class _ShapesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final ringPaint = Paint()
      ..color = const Color(0xFF1E1E38)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 24;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width * 0.4, size.height * 0.1),
        width: 85,
        height: 55,
      ),
      ringPaint,
    );

    final bluePaint = Paint()
      ..color = const Color(0xFF4ACFE6)
      ..style = PaintingStyle.fill;
    final matrix = Matrix4.identity()
      ..translate(size.width * 0.25, size.height * 0.55)
      ..rotateZ(-math.pi / 6);
    canvas.save();
    canvas.transform(matrix.storage);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-15, -45, 30, 90),
        const Radius.circular(15),
      ),
      bluePaint,
    );
    canvas.restore();

    final purplePaint = Paint()
      ..color = const Color(0xFF7E38E6)
      ..style = PaintingStyle.fill;
    final path = Path()
      ..moveTo(size.width * 0.6, size.height * 0.3)
      ..lineTo(size.width * 0.35, size.height * 0.8)
      ..lineTo(size.width * 0.85, size.height * 0.75)
      ..close();
    canvas.drawPath(path, purplePaint);

    final spherePaint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.white, Colors.grey.shade300],
      ).createShader(
        Rect.fromCircle(center: Offset(size.width * 0.72, size.height * 0.65), radius: 36),
      )
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.width * 0.72, size.height * 0.65), 36, spherePaint);

    final tealPaint = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0xFF55E6D3), const Color(0xFF1FA393)],
      ).createShader(
        Rect.fromCircle(center: Offset(size.width * 0.45, size.height * 0.95), radius: 30),
      )
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.width * 0.45, size.height * 0.95), 30, tealPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}