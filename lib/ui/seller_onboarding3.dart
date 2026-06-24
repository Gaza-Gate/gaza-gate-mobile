import 'package:flutter/material.dart';

class SellerOnboarding3Screen extends StatelessWidget {
  const SellerOnboarding3Screen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEDE8E3), // تم توحيد لون الخلفية مع الشاشات السابقة لراحة العين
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
                  const SizedBox(
                    height: 100,
                    child: Icon(Icons.groups, size: 85, color: Color(0xFFE07B39)),
                  ),
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF2EBE3),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'مجتمع داعم',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF5C4A3A),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'مع مجتمعك',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1A1A1A),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'انضم لمئات الأسر المنتجة في غزة، دعم تدريبي من منظمات دولية شريكة.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                      height: 1.7,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 28),
                  
                  // النقاط الثلاث (الثالثة نشطة ودائرية)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildDot(false), // الشاشة الأولى
                      _buildDot(false), // الشاشة الثانية
                      _buildDot(true),  // الشاشة الثالثة
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pushNamed(context, '/seller_register');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE07B39),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        elevation: 0,
                      ),
                      child: const Text(
                        'ابدأ الآن', // تم تغيير النص ليتناسب مع الشاشة الأخيرة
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