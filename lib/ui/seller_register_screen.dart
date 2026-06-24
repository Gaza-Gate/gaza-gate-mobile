import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class SellerRegisterScreen extends StatefulWidget {
  const SellerRegisterScreen({super.key});

  @override
  State<SellerRegisterScreen> createState() => _SellerRegisterScreenState();
}

class _SellerRegisterScreenState extends State<SellerRegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _storeNameController = TextEditingController();
  final _storeDescriptionController = TextEditingController();
  
  
  bool _obscurePassword = true;
  bool _isLoading = false;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _storeNameController.dispose();
    _storeDescriptionController.dispose();
    super.dispose();
  }

  Future<void> _signInWithGoogle() async {
    try {
      final GoogleSignInAccount? account = await _googleSignIn.signIn();
      if (account != null && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('مرحباً ${account.displayName ?? account.email} ✅'), backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('فشل تسجيل الدخول بجوجل ❌'), backgroundColor: Colors.red));
      }
    }
  }

  Future<void> _submit() async {
  // 1. التحقق من صحة الحقول
  if (_formKey.currentState!.validate()) {
    setState(() => _isLoading = true);
    
    // 2. إرسال البيانات للسيرفر
    final result = await ApiService.sellerRegister(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
      confirmPassword: _confirmPasswordController.text,
      storeName: _storeNameController.text.trim(),
      storeDescription: _storeDescriptionController.text.trim(),
    );
    
    setState(() => _isLoading = false);
    if (!mounted) return;

    // 3. فحص نجاح العملية (حسب رد السيرفر: status == success)
    if (result['status'] == 'success') {
      
      // حفظ الإيميل لاستخدامه في صفحة التحقق
      await StorageService.saveEmail(_emailController.text.trim());
      
      // الانتقال لصفحة التحقق
      Navigator.pushReplacementNamed(context, '/verify_code', arguments: _emailController.text.trim());
      
    } else {
      // 4. معالجة الخطأ
      print('Server Response: $result');
      String errorMessage = result['data']?['message'] ?? 'فشل التسجيل';
      
      // تحسين رسالة الخطأ إذا كان الإيميل مسجلاً مسبقاً
      if (errorMessage.contains("already registered")) {
        errorMessage = "هذا البريد الإلكتروني مسجل بالفعل، يرجى تسجيل الدخول.";
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorMessage), 
          backgroundColor: Colors.red,
        ),
      );
    }
  }
}
  InputDecoration _inputDecoration({required String hint}) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey, fontSize: 13),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Colors.orange)),
    );
  }

  Widget _buildLabel(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 8.0, right: 4),
    child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
  );

  Widget _buildGoogleButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton(
        onPressed: _signInWithGoogle,
        style: OutlinedButton.styleFrom(
          backgroundColor: Colors.white,
          side: BorderSide(color: Colors.grey.shade300),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          elevation: 0,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(width: 24, height: 24, child: CustomPaint(painter: _GoogleLogoPainter())),
            const SizedBox(width: 12),
            const Text('المتابعة عبر جوجل', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.black87)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Center(child: Text('أنشئ متجرك الآن 🚀', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold))),
                const SizedBox(height: 24),
                
                Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [_buildLabel('الاسم الثاني'), TextFormField(controller: _lastNameController, textAlign: TextAlign.right, validator: (v) => v!.isEmpty ? 'مطلوب' : null, decoration: _inputDecoration(hint: 'الاسم الثاني'))])),
                  const SizedBox(width: 12),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.end, children: [_buildLabel('الاسم الأول'), TextFormField(controller: _firstNameController, textAlign: TextAlign.right, validator: (v) => v!.isEmpty ? 'مطلوب' : null, decoration: _inputDecoration(hint: 'الاسم الأول'))])),
                ]),
                
                const SizedBox(height: 16),
               _buildLabel('البريد الالكتروني'),
TextFormField(
  controller: _emailController,
  textAlign: TextAlign.right,
  keyboardType: TextInputType.emailAddress,
  // أضف هذا الجزء للتحقق من البريد:
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'البريد الإلكتروني مطلوب';
    }
    // استخدام تعبير نمطي (Regex) للتحقق من شكل الإيميل
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'البريد الإلكتروني غير صالح';
    }
    return null;
  },
  decoration: _inputDecoration(hint: 'example@mail.com'),
),
                
                const SizedBox(height: 16),
                _buildLabel('كلمة المرور'),
                TextFormField(controller: _passwordController, textAlign: TextAlign.right,
                 obscureText: _obscurePassword,validator: (value) {
    if (value == null || value.isEmpty) return 'كلمة المرور مطلوبة';
    // Regex يتأكد من وجود حرف كبير، صغير، رقم، ورمز
    final passwordRegex = RegExp(r'^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[!@#\$&*~]).{8,}$');
    if (!passwordRegex.hasMatch(value)) {
      return 'يجب أن تحتوي على حرف كبير وصغير ورقم ورمز';
    }
    return null;
  }, decoration: _inputDecoration(hint: '••••••••').copyWith(
                  prefixIcon: IconButton(
      icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined, size: 18),
      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                )),),
                
                const SizedBox(height: 16),
                _buildLabel('تأكيد كلمة المرور'),
                TextFormField(controller: _confirmPasswordController, textAlign: TextAlign.right, obscureText: _obscurePassword, validator: (v) => v != _passwordController.text ? 'غير متطابقة' : null, decoration: _inputDecoration(hint: '••••••••').copyWith(
                  prefixIcon: IconButton(
      icon: Icon(_obscurePassword ? Icons.visibility_outlined : Icons.visibility_off_outlined, size: 18),
      onPressed: () => setState(() => _obscurePassword = !_obscurePassword),),
                ),),

                const SizedBox(height: 16),
                _buildLabel('اسم المتجر'),
                TextFormField(controller: _storeNameController, textAlign: TextAlign.right, decoration: _inputDecoration(hint: 'مثال: Gaza Gate')),

                const SizedBox(height: 16),
                _buildLabel('وصف المتجر'),
                TextFormField(controller: _storeDescriptionController, textAlign: TextAlign.right, maxLines: 3, decoration: _inputDecoration(hint: 'أضف وصفاً لمتجرك')),

                const SizedBox(height: 24),
                SizedBox(width: double.infinity, height: 50, 
                child: ElevatedButton(onPressed: _isLoading ? null : _submit, style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange, shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8))), child: _isLoading ? const CircularProgressIndicator(
                      color: Colors.white) 
                : const Text('إنشاء الحساب', style: TextStyle(
                  color: Colors.black, fontWeight: FontWeight.bold),))),
                
                const SizedBox(height: 20),
                _buildGoogleButton(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// الرسام الخاص بشعار جوجل
class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double cx = size.width / 2;
    final double cy = size.height / 2;
    final double r = size.width / 2;
    final strokeW = size.width * 0.2;
    final paint = Paint()..style = PaintingStyle.stroke..strokeWidth = strokeW..strokeCap = StrokeCap.round;
    final rect = Rect.fromCircle(center: Offset(cx, cy), radius: r * 0.72);
    paint.color = const Color(0xFFEA4335);
    canvas.drawArc(rect, -1.57, 1.9, false, paint);
    paint.color = const Color(0xFFFBBC05);
    canvas.drawArc(rect, 0.33, 1.1, false, paint);
    paint.color = const Color(0xFF34A853);
    canvas.drawArc(rect, 1.43, 1.1, false, paint);
    paint.color = const Color(0xFF4285F4);
    canvas.drawArc(rect, 2.53, 1.14, false, paint);
    final linePaint = Paint()..color = const Color(0xFF4285F4)..style = PaintingStyle.fill;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(cx, cy - strokeW / 2, r * 0.72, strokeW), const Radius.circular(4)), linePaint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}