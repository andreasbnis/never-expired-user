import 'package:flutter/material.dart';

import '../../configs/color_config.dart';
import '../../configs/text_style_config.dart';

class CircularPageIndicatorWidget extends StatelessWidget {
  final int currentPage;
  final int totalPage;
  final double size;

  const CircularPageIndicatorWidget({
    super.key,
    required this.currentPage,
    required this.totalPage,
    this.size = 70,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: Stack(
        children: [
          Container(
            height: size,
            width: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: ColorConfig.disable,
                width: 2,
              ),
            ),
            child: Center(
              child: Text(
                "$currentPage/$totalPage",
                style: TextStyleConfig.title2,
              ),
            ),
          ),
          CustomPaint(
            painter: IndicatorPainter(
              value: currentPage / totalPage,
            ),
          ),
        ],
      ),
    );
  }
}

class IndicatorPainter extends CustomPainter {
  final double value;

  IndicatorPainter({
    required this.value,
  }) : assert(value >= 0 && value <= 1);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke;

    final angle = 6.2832 * value;

    canvas.drawArc(
      const Offset(0, 0) & const Size(69, 69),
      -1.5708,
      angle,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
