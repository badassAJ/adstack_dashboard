import 'package:flutter/material.dart';
import 'dart:math' as math;

class PerformanceChartWidget extends StatelessWidget {
  const PerformanceChartWidget({super.key});

  @override
Widget build(BuildContext context) {
  final isNarrow = MediaQuery.of(context).size.width < 550;

  return Container(
    constraints: const BoxConstraints(minHeight: 260), // Let height scale naturally if wrapped
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.03),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    padding: const EdgeInsets.all(20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Wraps layout direction smoothly under extreme browser resizing actions
        Flex(
          direction: isNarrow ? Axis.vertical : Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: isNarrow ? CrossAxisAlignment.start : CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Over All Performance',
                  style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E)),
                ),
                SizedBox(height: 2),
                Text(
                  'The Years',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E)),
                ),
              ],
            ),
            if (isNarrow) const SizedBox(height: 12),
            Row(
              children: const [
                _LegendDot(color: Color(0xFFEE758D), label: 'Pending Done'),
                SizedBox(width: 16),
                _LegendDot(color: Color(0xFF635BEE), label: 'Project Done'),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          height: 180, // Keep painter surface fixed while parent stays adaptive
          child: CustomPaint(
            painter: _ChartPainter(),
            child: const SizedBox.expand(),
          ),
        ),
      ],
    ),
  );
}
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot({required this.color, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF9AA0B4), fontWeight: FontWeight.w500)),
      ],
    );
  }
}

class _ChartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const leftPad = 32.0;
    final chartW = size.width - leftPad;
    final chartH = size.height - 24.0;
    final years = ['2015', '2016', '2017', '2018', '2019', '2020'];
    final yLabels = ['0', '10', '20', '30', '40', '50'];

    final yPaint = TextPainter(textDirection: TextDirection.ltr);
    for (int i = 0; i < yLabels.length; i++) {
      final y = chartH - (i / (yLabels.length - 1)) * chartH;
      yPaint.text = TextSpan(
        text: yLabels[i],
        style: const TextStyle(color: Color(0xFFB0B5C6), fontSize: 10, fontWeight: FontWeight.w500),
      );
      yPaint.layout();
      yPaint.paint(canvas, Offset(0, y - 6));

      canvas.drawLine(Offset(leftPad, y), Offset(size.width, y), Paint()..color = const Color(0xFFEBF0F6)..strokeWidth = 1);
    }

    for (int i = 0; i < years.length; i++) {
      final x = leftPad + (i / (years.length - 1)) * chartW;
      final xPaint = TextPainter(
        text: TextSpan(
          text: years[i],
          style: const TextStyle(color: Color(0xFFB0B5C6), fontSize: 10, fontWeight: FontWeight.w500),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      xPaint.paint(canvas, Offset(x - xPaint.width / 2, chartH + 8));
    }

    _drawLinearWave(canvas, leftPad, chartW, chartH, const Color(0xFFEE758D), 0.35, 0.45, 0.0);
    _drawLinearWave(canvas, leftPad, chartW, chartH, const Color(0xFF635BEE), 0.45, 0.35, math.pi * 0.9);

    final tooltipX = leftPad + (3 / (years.length - 1)) * chartW;
    final tooltipY = chartH * (1 - 0.58);
    _drawActiveTooltip(canvas, tooltipX, tooltipY, '2023\n• 55');
  }

  void _drawLinearWave(Canvas canvas, double leftPad, double chartW, double chartH, Color color, double amp, double offset, double phase) {
    final path = Path();
    final points = <Offset>[];

    for (int i = 0; i <= 120; i++) {
      final t = i / 120.0;
      final x = leftPad + t * chartW;
      final wave = math.sin(t * math.pi * 2.8 - phase);
      final y = chartH * (1 - (offset + amp * 0.6 * wave));
      points.add(Offset(x, y));
    }

    path.moveTo(points.first.dx, points.first.dy);
    for (int i = 1; i < points.length; i++) {
      path.lineTo(points[i].dx, points[i].dy);
    }

    canvas.drawPath(path, Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 3.5..strokeCap = StrokeCap.round);
  }

  void _drawActiveTooltip(Canvas canvas, double x, double y, String text) {
    final shadowPaint = Paint()..color = const Color(0xFF635BEE).withOpacity(0.25)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6);
    final bgRect = RRect.fromRectAndRadius(Rect.fromCenter(center: Offset(x, y - 26), width: 56, height: 34), const Radius.circular(8));
    
    canvas.drawRRect(bgRect, shadowPaint);
    canvas.drawRRect(bgRect, Paint()..color = const Color(0xFF635BEE));

    final tp = TextPainter(
      text: TextSpan(text: text, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, height: 1.2)),
      textDirection: TextDirection.ltr,
      textAlign: TextAlign.center,
    )..layout(maxWidth: 56);
    tp.paint(canvas, Offset(x - tp.width / 2, (y - 26) - tp.height / 2));

    canvas.drawCircle(Offset(x, y), 6, Paint()..color = const Color(0xFF635BEE));
    canvas.drawCircle(Offset(x, y), 3.5, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}