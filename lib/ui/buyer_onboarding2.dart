import 'package:flutter/material.dart';

class BuyerOnboarding2Screen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // لون الخلفية كما في التصميم
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // الأيقونة (استبدلها بأيقونتك الخاصة)
                  Icon(Icons.security, size: 100, color: Colors.orange),
                  SizedBox(height: 10),
                  // نص "ضمان الجودة"
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(color: Colors.orange[50], borderRadius: BorderRadius.circular(10)),
                    child: Text("ضمان الجودة", style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                  ),
                  SizedBox(height: 20),
                  // العنوان الرئيسي
                  Text("بائعون موثوقون", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 15),
                  // النص الفرعي
                  Text("كل بائع يمر بمراجعة دقيقة. قيم تجربتك وساهم في رفع جودة المنصة.", textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[700])),
                  SizedBox(height: 25),
                  // مؤشر الصفحات (Dots)
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    CircleAvatar(radius: 5, backgroundColor: Colors.grey[300]),
                    SizedBox(width: 5),
                    CircleAvatar(radius: 5, backgroundColor: Colors.orange),
                    SizedBox(width: 5),
                    CircleAvatar(radius: 5, backgroundColor: Colors.grey[300]),
                  ]),
                  SizedBox(height: 30),
                  // زر التالي
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.orange, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                      onPressed: () {
                        // التنقل باستخدام الروت
                        Navigator.pushNamed(context, '/buyer-onboarding3');
                      },
                      child: Text("التالي", style: TextStyle(fontSize: 18, color: Colors.white)),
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