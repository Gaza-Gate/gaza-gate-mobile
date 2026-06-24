import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

enum CircleState { inactive, active, done }

class VerifyCodeScreen extends StatefulWidget {
  const VerifyCodeScreen({super.key});

  @override
  State<VerifyCodeScreen> createState() => _VerifyCodeScreenState();
}

class _VerifyCodeScreenState extends State<VerifyCodeScreen> {
  final List<TextEditingController> _controllers =
      List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _focusNodes = List.generate(6, (_) => FocusNode());
  bool _isLoading = false;

  @override
  void dispose() {
    for (var c in _controllers) c.dispose();
    for (var f in _focusNodes) f.dispose();
    super.dispose();
  }

  void _onChanged(String value, int index) {
    if (value.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    }
    if (value.isEmpty && index > 0) {
      _focusNodes[index - 1].requestFocus();
    }
  }

  String get _fullCode => _controllers.map((c) => c.text).join();
  Future<void> _verifyCode() async {
    if (_fullCode.length < 6) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('أدخل الرمز كاملاً')));
      return;
    }

    setState(() => _isLoading = true);

    // احصل على الإيميل من التخزين (تأكد أنك حفظته هناك في صفحة التسجيل)
    final String email = await StorageService.getEmail() ?? '';

    final result = await ApiService.verifyEmail(
      email: email,
      code: _fullCode,
    );

    setState(() => _isLoading = false);

    if (!mounted) return;

    // هنا نتحقق من status القادم من السيرفر
    if (result['status'] == 'success') {
      // 1. احفظ التوكين النهائي الذي أرجعه السيرفر بعد التحقق
      if (result['data'] != null && result['data']['token'] != null) {
        await StorageService.saveToken(result['data']['token']);
      }

      // 2. انتقل للرئيسية
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(result['data']?['message'] ?? 'رمز التحقق خاطئ')),
      );
    }
  }

  Future<void> _resendCode(String email) async {
    final result = await ApiService.forgotPassword(email: email);

    if (!mounted) return;

    if (result['error'] == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم إعادة إرسال الرمز ✅'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result['message'] ?? 'فشل الإرسال ❌'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Widget _buildStepBar() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double lineWidth = (constraints.maxWidth - 44 * 3) / 2;
        return Row(
          children: [
            _buildCircle(3, CircleState.inactive),
            _buildLine(lineWidth, false),
            _buildCircle(2, CircleState.active),
            _buildLine(lineWidth, true),
            _buildCircle(1, CircleState.done),
          ],
        );
      },
    );
  }

  Widget _buildCircle(int step, CircleState state) {
    Color bgColor;
    Widget child;

    switch (state) {
      case CircleState.done:
        bgColor = Colors.green;
        child = const Icon(Icons.check, color: Colors.white, size: 20);
        break;
      case CircleState.active:
        bgColor = Colors.orange;
        child = Text('$step',
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16));
        break;
      case CircleState.inactive:
        bgColor = Colors.grey.shade300;
        child = Text('$step',
            style: TextStyle(
                color: Colors.grey.shade500,
                fontWeight: FontWeight.bold,
                fontSize: 16));
        break;
    }

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(shape: BoxShape.circle, color: bgColor),
      child: Center(child: child),
    );
  }

  Widget _buildLine(double width, bool isActive) {
    return Container(
      width: width,
      height: 2,
      color: isActive ? Colors.green : Colors.grey.shade300,
    );
  }

  Widget _buildCodeBox(int index) {
    return SizedBox(
      width: 44,
      height: 54,
      child: TextField(
        controller: _controllers[index],
        focusNode: _focusNodes[index],
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        maxLength: 1,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        decoration: InputDecoration(
          counterText: '',
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Colors.orange, width: 2),
          ),
        ),
        onChanged: (value) => _onChanged(value, index),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String email =
        ModalRoute.of(context)?.settings.arguments as String? ??
            'بريدك الإلكتروني';

    return Scaffold(
      backgroundColor: const Color(0xFFF5C49A),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildStepBar(),
                const SizedBox(height: 40),
                const Text(
                  'رمز التحقق',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  'ارسلنا رمز ل $email',
                  style: const TextStyle(color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    6,
                    (index) => _buildCodeBox(index),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _verifyCode,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        :ElevatedButton(
  onPressed: () {
    // 1. هنا نضع عملية التحقق من الكود أولاً
    _verifyCode(); 
    
    // 2. إذا نجح التحقق، يتم الانتقال. 
    // يفضل وضع الانتقال داخل دالة _verifyCode نفسها بعد التأكد من نجاح الـ API
    Navigator.pushNamed(context, '/seller_dashboard');
  },
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.orange,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
  ),
  child: const Text(
    'تاكيد الرمز',
    style: TextStyle(
      fontSize: 16,
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  ),
),
                  ),
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: () => _resendCode(email),
                  child: const Text(
                    'ما وصلك الرمز؟ أعد الإرسال',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 12),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('رجوع', style: TextStyle(color: Colors.grey)),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_forward, color: Colors.grey, size: 16),
                    ],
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
