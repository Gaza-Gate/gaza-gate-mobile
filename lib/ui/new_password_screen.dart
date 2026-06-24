import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

enum CircleState { inactive, active, done }

class NewPasswordScreen extends StatefulWidget {
  const NewPasswordScreen({super.key});

  @override
  State<NewPasswordScreen> createState() => _NewPasswordScreenState();
}

class _NewPasswordScreenState extends State<NewPasswordScreen> {
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _savePassword() async {
    if (_newPasswordController.text.isEmpty ||
        _confirmPasswordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى ملء جميع الحقول')),
      );
      return;
    }

    if (_newPasswordController.text != _confirmPasswordController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('كلمتا المرور غير متطابقتين ❌')),
      );
      return;
    }

    if (_newPasswordController.text.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('كلمة المرور يجب أن تكون 6 أحرف على الأقل')),
      );
      return;
    }

    setState(() => _isLoading = true);

    // جلب الإيميل المحفوظ
    final email = await StorageService.getEmail() ?? '';

    final result = await ApiService.resetPassword(
      email: email,
      newPassword: _newPasswordController.text,
    );

    setState(() => _isLoading = false);

    if (!mounted) return;

    if (result['error'] == null) {
      // مسح البيانات المؤقتة
      await StorageService.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('تم تغيير كلمة المرور بنجاح ✅'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.pushNamedAndRemoveUntil(
        context,
        '/seller_login',
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result['message'] ?? 'فشل تغيير كلمة المرور ❌'),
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
            _buildCircle(3, CircleState.active),
            _buildLine(lineWidth, false),
            _buildCircle(2, CircleState.done),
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

  InputDecoration _inputDecoration({
    required String hint,
    required bool obscure,
    required VoidCallback onToggle,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Colors.grey),
      suffixIcon: const Icon(Icons.lock_outline, color: Colors.grey),
      prefixIcon: GestureDetector(
        onTap: onToggle,
        child: Icon(
          obscure
              ? Icons.visibility_outlined
              : Icons.visibility_off_outlined,
          color: Colors.grey,
        ),
      ),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: Colors.orange),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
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
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _buildStepBar(),
                const SizedBox(height: 40),
                const Center(
                  child: Text(
                    'كلمة مرور جديدة',
                    style: TextStyle(
                        fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 32),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text('كلمة المرور الجديدة',
                      style: TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 14)),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _newPasswordController,
                  textAlign: TextAlign.right,
                  obscureText: _obscureNew,
                  decoration: _inputDecoration(
                    hint: '••••••••••••',
                    obscure: _obscureNew,
                    onToggle: () =>
                        setState(() => _obscureNew = !_obscureNew),
                  ),
                ),
                const SizedBox(height: 20),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text('تأكيد كلمة المرور',
                      style: TextStyle(
                          fontWeight: FontWeight.w500, fontSize: 14)),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _confirmPasswordController,
                  textAlign: TextAlign.right,
                  obscureText: _obscureConfirm,
                  decoration: _inputDecoration(
                    hint: '••••••••••••',
                    obscure: _obscureConfirm,
                    onToggle: () => setState(
                        () => _obscureConfirm = !_obscureConfirm),
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _savePassword,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white)
                        : const Text(
                            'حفظ كلمة المرور الجديدة',
                            style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                                fontWeight: FontWeight.bold),
                          ),
                  ),
                ),
                const SizedBox(height: 20),
                Center(
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('رجوع',
                            style: TextStyle(color: Colors.grey)),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward,
                            color: Colors.grey, size: 16),
                      ],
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