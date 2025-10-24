import 'package:flutter/material.dart';

class QrScannerOverlay extends StatelessWidget {
  final Color borderColor;
  final double borderRadius;
  final double borderLength;
  final double borderWidth;
  final double cutOutSize;

  const QrScannerOverlay({
    super.key,
    required this.borderColor,
    this.borderRadius = 20,
    this.borderLength = 30,
    this.borderWidth = 10,
    this.cutOutSize = 250,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Semi-transparent overlay
        ColorFiltered(
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.5),
            BlendMode.srcOut,
          ),
          child: Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  color: Colors.black,
                  backgroundBlendMode: BlendMode.dstOut,
                ),
                child: Align(
                  alignment: Alignment.center,
                  child: Container(
                    height: cutOutSize,
                    width: cutOutSize,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(borderRadius),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Border corners
        Center(
          child: SizedBox(
            width: cutOutSize,
            height: cutOutSize,
            child: CustomPaint(
              painter: QrScannerBorderPainter(
                borderColor: borderColor,
                borderRadius: borderRadius,
                borderLength: borderLength,
                borderWidth: borderWidth,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class QrScannerBorderPainter extends CustomPainter {
  final Color borderColor;
  final double borderRadius;
  final double borderLength;
  final double borderWidth;

  QrScannerBorderPainter({
    required this.borderColor,
    required this.borderRadius,
    required this.borderLength,
    required this.borderWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = borderColor
      ..strokeWidth = borderWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    final width = size.width;
    final height = size.height;

    // Top-left corner
    path.moveTo(borderRadius, 0);
    path.lineTo(borderLength, 0);
    path.moveTo(0, borderRadius);
    path.lineTo(0, borderLength);

    // Top-right corner
    path.moveTo(width - borderLength, 0);
    path.lineTo(width - borderRadius, 0);
    path.moveTo(width, borderRadius);
    path.lineTo(width, borderLength);

    // Bottom-left corner
    path.moveTo(0, height - borderLength);
    path.lineTo(0, height - borderRadius);
    path.moveTo(borderRadius, height);
    path.lineTo(borderLength, height);

    // Bottom-right corner
    path.moveTo(width - borderLength, height);
    path.lineTo(width - borderRadius, height);
    path.moveTo(width, height - borderLength);
    path.lineTo(width, height - borderRadius);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
