import 'package:flutter/material.dart';

class SellerOnboarding1Screen extends StatelessWidget {
  const SellerOnboarding1Screen({super.key});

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
                  CustomPaint(
                    size: const Size(100, 100),
                    painter: _HouseHeartPainter(),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2EBE3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'للبائعين',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF5C4A3A),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'بيتك متجرك',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1A1A1A),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'حوّل هاتفك إلى متجر ذكي، لا رسوم تسجيل فقط\nعمولة صغيرة عند البيع',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.7,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  
                  // النقاط الثلاث (الأولى نشطة ودائرية)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDot(true),   // الشاشة الأولى
                      _buildDot(false),  // الشاشة الثانية
                      _buildDot(false),  // الشاشة الثالثة
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/seller-onboarding2');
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

  // ودجت النقطة الدائرية الثابتة بدون عرض إضافي
  Widget _buildDot(bool isActive) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFE67E22) : Colors.grey.shade300,
        shape: BoxShape.circle, // شكل دائري تماماً
      ),
    );
  }
}

// رسام أيقونة البيت بقلب للشاشة الأولى
class _HouseHeartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE07B39)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.0
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final double w = size.width;
    final double h = size.height;

    final housePath = Path();
    housePath.moveTo(w * 0.15, h * 0.52);
    housePath.lineTo(w * 0.15, h * 0.88);
    housePath.lineTo(w * 0.85, h * 0.88);
    housePath.lineTo(w * 0.85, h * 0.52);
    housePath.moveTo(w * 0.08, h * 0.55);
    housePath.lineTo(w * 0.50, h * 0.10);
    housePath.lineTo(w * 0.92, h * 0.55);

    canvas.drawPath(housePath, paint);

    final heartPaint = Paint()
      ..color = const Color(0xFFE07B39)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final double hx = w * 0.50;
    final double hy = h * 0.66;
    final double hs = w * 0.15;

    final heartPath = Path();
    heartPath.moveTo(hx, hy + hs * 0.8);
    heartPath.cubicTo(hx - hs * 1.5, hy, hx - hs * 1.5, hy - hs, hx, hy - hs * 0.4);
    heartPath.cubicTo(hx + hs * 1.5, hy - hs, hx + hs * 1.5, hy, hx, hy + hs * 0.8);

    canvas.drawPath(heartPath, heartPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}