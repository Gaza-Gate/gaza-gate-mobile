import 'package:flutter/material.dart';

class BuyerOnboarding3Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8DED3), // لون خلفية قريب من التصميم
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 2,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // أيقونة عربة التسوق
                  const Icon(Icons.shopping_cart_outlined, size: 100, color: Colors.orange),
                  const SizedBox(height: 15),
                  
                  // شارة "للمشترين"
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.orange.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text("للمشترين", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 20),
                  
                  // العنوان
                  const Text("تسوق من بيتك", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Colors.black)),
                  const SizedBox(height: 15),
                  
                  // الوصف
                  Text(
                    "ابحث عن بائعين قريبين منك وقلل تكلفة التوصيل. تتبع طلبك لحظة بلحظة.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey[600], height: 1.5),
                  ),
                  const SizedBox(height: 30),
                  
                  // مؤشر الصفحات
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    CircleAvatar(radius: 5, backgroundColor: Colors.grey[300]),
                    const SizedBox(width: 5),
                    CircleAvatar(radius: 5, backgroundColor: Colors.grey[300]),
                    const SizedBox(width: 5),
                    const CircleAvatar(radius: 5, backgroundColor: Colors.orange),
                  ]),
                  const SizedBox(height: 35),
                  
                  // زر "ابدأ"
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {
                        // التنقل للشاشة التالية
                        Navigator.pushNamed(context, '/buyer_register');
                      },
                      child: const Text("ابدأ", style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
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
}