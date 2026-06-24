import 'package:flutter/material.dart';

class GazaPortalScreen extends StatelessWidget {
  const GazaPortalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // جلب عرض الشاشة لتحديد مظهر متجاوب
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Scaffold(
      backgroundColor: Colors.grey.shade50, // خلفية مريحة للعين
      appBar: AppBar(
        title: const Text(
          "بوابة غزة",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.orange.shade700,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(16)),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 30.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // الشعار أو جملة الترحيب المحدثة
                const Text(
                  "أهلاً بك في منصة بوابة غزة",
                  style: TextStyle(
                    fontSize: 24, 
                    fontWeight: FontWeight.w900,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                Text(
                  "اختر البوابة المناسبة لبدء تجربتك معنا",
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),

                // عرض متجاوب: عمودي على الهواتف، وأفقي على الشاشات الأكبر
                if (isMobile)
                  Column(
                    children: [
                      _buildPortalCard(
                        context: context,
                        title: "بوابة البائع",
                        description: "أدر منتجاتك، تتبع مبيعاتك، ونمِ عملك الخاص بكل سهولة.",
                        imagePath: 'assets/images/p2.jpeg',
                        icon: Icons.storefront_rounded,
                        primaryColor: Colors.orange.shade700,
                        onRegister: () => Navigator.pushNamed(context, '/seller-onboarding1'),
                        onLogin: () => Navigator.pushNamed(context, '/seller_login'),
                      ),
                      const SizedBox(height: 20),
                      _buildPortalCard(
                        context: context,
                        title: "بوابة المشتري",
                        description: "تسوق أفضل المنتجات، تتبع طلباتك، وتواصل مع البائعين مباشرة.",
                        imagePath: 'assets/images/p1.jpeg',
                        icon: Icons.shopping_bag_rounded,
                        primaryColor: Colors.orange.shade700, // تنويع الألوان يعطي هوية بصرية أفضل
                        onRegister: () => Navigator.pushNamed(context, '/buyer-onboarding1'),
                        onLogin: () => Navigator.pushNamed(context, '/buyer_login'),
                      ),
                    ],
                  )
                else
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildPortalCard(
                          context: context,
                          title: "بوابة البائع",
                          description: "أدر منتجاتك، تتبع مبيعاتك، ونمِ عملك الخاص بكل سهولة.",
                          imagePath: 'assets/images/p2.jpeg',
                          icon: Icons.storefront_rounded,
                          primaryColor: Colors.orange.shade700,
                          onRegister: () => Navigator.pushNamed(context, '/seller-onboarding1'),
                          onLogin: () => Navigator.pushNamed(context, '/seller_login'),
                        ),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: _buildPortalCard(
                          context: context,
                          title: "بوابة المشتري",
                          description: "تسوق أفضل المنتجات، تتبع طلباتك، وتواصل مع البائعين مباشرة.",
                          imagePath: 'assets/images/p1.jpeg',
                          icon: Icons.shopping_bag_rounded,
                          primaryColor: Colors.teal.shade600,
                          onRegister: () => Navigator.pushNamed(context, '/buyer_onboarding1'),
                          onLogin: () => Navigator.pushNamed(context, '/buyer_login'),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPortalCard({
    required BuildContext context,
    required String title,
    required String description,
    required String imagePath,
    required IconData icon,
    required Color primaryColor,
    required VoidCallback onRegister,
    required VoidCallback onLogin,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Theme(
          // لإزالة تأثير الـ Splash الزائد عند الضغط على الأزرار بشكل غير متناسق
          data: Theme.of(context).copyWith(useMaterial3: true),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // الحاوية العلوية للصورة أو الأيقونة البديلة
                Container(
                  height: 130,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: primaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Center(
                    child: Image.asset(
                      imagePath,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => Icon(
                        icon,
                        size: 60,
                        color: primaryColor,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // عنوان البطاقة
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20, 
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade900,
                  ),
                ),
                const SizedBox(height: 10),

                // الوصف (تم تحديد الارتفاع لمنع المشاكل واختلال المحاذاة)
                SizedBox(
                  height: 45,
                  child: Text(
                    description,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 13, 
                      color: Colors.grey.shade600,
                      height: 1.5,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 24),

                // زر إنشاء الحساب (الأساسي)
                ElevatedButton(
                  onPressed: onRegister,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: const Text(
                    "إنشاء حساب جديد",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 12),

                // زر تسجيل الدخول (الثانوي)
                OutlinedButton(
                  onPressed: onLogin,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: primaryColor,
                    side: BorderSide(color: primaryColor.withOpacity(0.5), width: 1.5),
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    "تسجيل الدخول",
                    style: TextStyle(
                      fontSize: 15, 
                      fontWeight: FontWeight.bold,
                      color: primaryColor,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}