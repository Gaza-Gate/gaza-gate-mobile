import 'package:flutter/material.dart';

class SellerOnboarding2Screen extends StatelessWidget {
  const SellerOnboarding2Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE8E3),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.07),
                    blurRadius: 24,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 110,
                    height: 100,
                    child: CustomPaint(
                      painter: _ChartArrowPainter(),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2EBE3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'إدارة سهلة',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF5C4A3A),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'تحكّم بمبيعاتك',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1A1A1A),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'لوحة تحكم بسيطة لإدارة منتجاتك وطلباتك\nوأرباحك من موبايلك مباشرة',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.7,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  
                  // النقاط الثلاث (الثانية نشطة ودائرية)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDot(false), // الشاشة الأولى
                      _buildDot(true),  // الشاشة الثانية
                      _buildDot(false), // الشاشة الثالثة
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/seller-onboarding3');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE07B39),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'التالي',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFE67E22) : Colors.grey.shade300,
        shape: BoxShape.circle,
      ),
    );
  }
}

// رسام أيقونة الرسم البياني الصاعد للشاشة الثانية
class _ChartArrowPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE07B39)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.0
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final double w = size.width;
    final double h = size.height;

    canvas.drawLine(Offset(w * 0.08, h * 0.85), Offset(w * 0.92, h * 0.85), paint);
    canvas.drawLine(Offset(w * 0.08, h * 0.85), Offset(w * 0.08, h * 0.05), paint);

    final linePaint = Paint()
      ..color = const Color(0xFFE07B39)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final chartPath = Path();
    chartPath.moveTo(w * 0.15, h * 0.75);
    chartPath.lineTo(w * 0.35, h * 0.55);
    chartPath.lineTo(w * 0.55, h * 0.62);
    chartPath.lineTo(w * 0.80, h * 0.20);

    canvas.drawPath(chartPath, linePaint);

    final arrowPaint = Paint()
      ..color = const Color(0xFFE07B39)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawLine(Offset(w * 0.80, h * 0.20), Offset(w * 0.65, h * 0.20), arrowPaint);
    canvas.drawLine(Offset(w * 0.80, h * 0.20), Offset(w * 0.80, h * 0.36), arrowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}