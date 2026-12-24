import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final Color cream = Color(0xFFFFF8E9);
final Color deepGreen = Color(0xFF07564F);
final Color textGreen = Color(0xFF07564F);
final Color orange = Color(0xFFF47A24);

class WelcomeScreen extends StatelessWidget {
  void goToNextScreen(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const ComprehensiveAppShell(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.sizeOf(context);

    return Scaffold(
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Stack(
          children: [
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(color: cream),
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              height: screenSize.height * 0.22,
              child: CustomPaint(
                painter: BottomLandscapePainter(),
              ),
            ),

            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  return SingleChildScrollView(
                    physics: BouncingScrollPhysics(),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 22),
                        child: Column(
                          children: [
                            SizedBox(height: screenSize.height * 0.012),

                            SizedBox(
                              height: screenSize.height * 0.47,
                              width: double.infinity,
                              child: Image.asset(
                                'assets/adventure_illustration.png',
                                fit: BoxFit.contain,
                                alignment: Alignment.center,
                              ),
                            ),

                            SizedBox(height: screenSize.height * 0.018),

                            Text(
                              'اكتشف مغامرتك\nالترفيهية وشاركها',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: textGreen,
                                fontSize: 34,
                                height: 1.35,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0,
                              ),
                            ),

                            SizedBox(height: 8),

                            SizedBox(
                              width: 250,
                              height: 22,
                              child: CustomPaint(
                                painter: OrangeUnderlinePainter(),
                              ),
                            ),

                            SizedBox(height: screenSize.height * 0.075),

                            SizedBox(
                              width: 285,
                              height: 68,
                              child: ElevatedButton(
                                onPressed: () => goToNextScreen(context),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: deepGreen,
                                  foregroundColor: Colors.white,
                                  elevation: 0,
                                  shape: StadiumBorder(),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      'ابدأ الآن',
                                      style: TextStyle(
                                        fontSize: 25,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    SizedBox(width: 20),
                                    CircleAvatar(
                                      radius: 21,
                                      backgroundColor: Colors.white,
                                      child: Icon(
                                        Icons.arrow_forward_rounded,
                                        color: deepGreen,
                                        size: 27,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            SizedBox(height: 16),

                            TextButton(
                              onPressed: () => goToNextScreen(context),
                              style: TextButton.styleFrom(
                                foregroundColor: textGreen,
                              ),
                              child: Text(
                                'تخطي',
                                style: TextStyle(
                                  fontSize: 21,
                                  fontWeight: FontWeight.w600,
                                  decoration: TextDecoration.underline,
                                  decorationThickness: 1.5,
                                ),
                              ),
                            ),

                            SizedBox(height: screenSize.height * 0.025),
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
      ),
    );
  }
}


class OrangeUnderlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = orange
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final Path path = Path()
      ..moveTo(4, size.height * 0.78)
      ..quadraticBezierTo(
        size.width * 0.50,
        -size.height * 0.12,
        size.width - 4,
        size.height * 0.78,
      );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}

class BottomLandscapePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final Paint back = Paint()..color = Color(0xFFD2E5D9);
    final Paint middle = Paint()..color = Color(0xFF9FC8B7);
    final Paint front = Paint()..color = Color(0xFF155E50);
    final Paint water = Paint()..color = Color(0xFFB7DFD8);

    final Path backPath = Path()
      ..moveTo(0, size.height * 0.55)
      ..lineTo(size.width * 0.22, size.height * 0.20)
      ..lineTo(size.width * 0.38, size.height * 0.53)
      ..lineTo(size.width * 0.58, size.height * 0.26)
      ..lineTo(size.width * 0.82, size.height * 0.62)
      ..lineTo(size.width, size.height * 0.34)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(backPath, back);

    final Path middlePath = Path()
      ..moveTo(0, size.height * 0.72)
      ..lineTo(size.width * 0.18, size.height * 0.43)
      ..lineTo(size.width * 0.34, size.height * 0.73)
      ..lineTo(size.width * 0.57, size.height * 0.45)
      ..lineTo(size.width * 0.78, size.height * 0.78)
      ..lineTo(size.width, size.height * 0.48)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(middlePath, middle);

    final Path lake = Path()
      ..moveTo(size.width * 0.30, size.height)
      ..quadraticBezierTo(
        size.width * 0.50,
        size.height * 0.70,
        size.width * 0.72,
        size.height,
      )
      ..close();

    canvas.drawPath(lake, water);

    final Path leftTrees = Path()
      ..moveTo(0, size.height * 0.76)
      ..lineTo(size.width * 0.09, size.height * 0.52)
      ..lineTo(size.width * 0.18, size.height * 0.82)
      ..lineTo(size.width * 0.27, size.height * 0.68)
      ..lineTo(size.width * 0.38, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(leftTrees, front);

    final Path rightTrees = Path()
      ..moveTo(size.width, size.height * 0.70)
      ..lineTo(size.width * 0.91, size.height * 0.48)
      ..lineTo(size.width * 0.82, size.height * 0.80)
      ..lineTo(size.width * 0.73, size.height * 0.68)
      ..lineTo(size.width * 0.63, size.height)
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(rightTrees, front);

    drawPine(canvas, Offset(size.width * 0.08, size.height * 0.64), 0.85, front);
    drawPine(canvas, Offset(size.width * 0.17, size.height * 0.77), 0.58, front);
    drawPine(canvas, Offset(size.width * 0.91, size.height * 0.62), 0.95, front);
    drawPine(canvas, Offset(size.width * 0.82, size.height * 0.78), 0.60, front);
  }

  void drawPine(Canvas canvas, Offset base, double scale, Paint paint) {
    final Path path = Path()
      ..moveTo(base.dx, base.dy - 76 * scale)
      ..lineTo(base.dx - 25 * scale, base.dy - 25 * scale)
      ..lineTo(base.dx - 12 * scale, base.dy - 25 * scale)
      ..lineTo(base.dx - 34 * scale, base.dy + 8 * scale)
      ..lineTo(base.dx + 34 * scale, base.dy + 8 * scale)
      ..lineTo(base.dx + 12 * scale, base.dy - 25 * scale)
      ..lineTo(base.dx + 25 * scale, base.dy - 25 * scale)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
