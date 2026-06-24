import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'https://gaza-gate-backend.onrender.com';

  // ── Headers ──
  static Map<String, String> _headers({String? token}) {
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // ── Seller Local Login ──
  static Future<Map<String, dynamic>> sellerLogin({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/api/auth/seller/local/login'),
        headers: _headers(),
        body: jsonEncode({'email': email, 'password': password}),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'error': 'تعذر الاتصال بالسيرفر'};
    }
  }

  // ── Seller Local Register ──
  static Future<Map<String, dynamic>> sellerRegister({
  required String firstName,
  required String lastName,
  required String email,
  required String password,
  required String confirmPassword,
  required String storeName,
  required String storeDescription , 
}) async {
  try {
      print("Sending to API: firstName=$firstName, email=$email, storeName=$storeName");
       print("Full Body JSON: ${jsonEncode({
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
        'confirmPassword': confirmPassword,
        'storeName': storeName,
        'storeDescription': storeDescription,
      })}");
    final response = await http.post(
      // الرابط الصحيح من Postman
      Uri.parse('$baseUrl/api/auth/seller/local/register'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'firstName': firstName,
        'lastName': lastName,
        'email': email,
        'password': password,
        'confirmPassword':confirmPassword, // مطلوب حسب Postman
        'storeName': storeName,
        "storeDescription":storeDescription,
        
      }),
    );
        print("Response Status: ${response.statusCode}");
        print("Response Body: ${response.body}");  
    return jsonDecode(response.body);
  } catch (e) {
    return {'message': 'خطأ في الاتصال: $e'};
  }
}

  // ── Forgot Password ──
  static Future<Map<String, dynamic>> forgotPassword({
    required String email,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/forgot/password'),
        headers: _headers(),
        body: jsonEncode({'email': email}),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'error': 'تعذر الاتصال بالسيرفر'};
    }
  }

  // ── Verify Reset Code ──
  static Future<Map<String, dynamic>> verifyResetCode({
    required String email,
    required String code,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/verify/reset/code'),
        headers: _headers(),
        body: jsonEncode({'email': email, 'code': code}),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'error': 'تعذر الاتصال بالسيرفر'};
    }
  }

  // ── Reset Password ──
  static Future<Map<String, dynamic>> resetPassword({
    required String email,
    required String newPassword,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/reset/password'),
        headers: _headers(),
        body: jsonEncode({
          'email': email,
          'new_password': newPassword,
        }),
      );
      return jsonDecode(response.body);
    } catch (e) {
      return {'error': 'تعذر الاتصال بالسيرفر'};
    }
  }

  // ── Verify Email ──
  static Future<Map<String, dynamic>> verifyEmail({
  required String email,
  required String code,
}) async {
  try {
    final response = await http.post(
      Uri.parse('$baseUrl/verify/email'),
      headers: {'Content-Type': 'application/json'}, // لا نحتاج توكن هنا
      body: jsonEncode({'email': email, 'code': code}),
    );
    return jsonDecode(response.body);
  } catch (e) {
    return {'error': 'تعذر الاتصال بالسيرفر'};
  }
}
  // ── Seller Google Login ──
static Future<Map<String, dynamic>> sellerGoogleLogin({
  required String idToken,
}) async {
  try {
    final response = await http.post(
      Uri.parse('$baseUrl/seller/google/login'),
      headers: _headers(),
      body: jsonEncode({'id_token': idToken}),
    );
    return jsonDecode(response.body);
  } catch (e) {
    return {'error': 'تعذر الاتصال بالسيرفر'};
  }
}
// ── Buyer Local Register ──
static Future<Map<String, dynamic>> buyerRegister({
  required String email,
  required String password,
}) async {
  try {
    final response = await http.post(
      Uri.parse('$baseUrl/customer/local/register'),
      headers: _headers(),
      body: jsonEncode({'email': email, 'password': password}),
    );
    return jsonDecode(response.body);
  } catch (e) {
    return {'error': 'تعذر الاتصال بالسيرفر'};
  }
}

// ── Buyer Google Register ──
static Future<Map<String, dynamic>> buyerGoogleRegister({
  required String idToken,
}) async {
  try {
    final response = await http.post(
      Uri.parse('$baseUrl/customer/google/register'),
      headers: _headers(),
      body: jsonEncode({'id_token': idToken}),
    );
    return jsonDecode(response.body);
  } catch (e) {
    return {'error': 'تعذر الاتصال بالسيرفر'};
  }
}
// ── Buyer Local Login ──
static Future<Map<String, dynamic>> buyerLogin({
  required String email,
  required String password,
}) async {
  try {
    final response = await http.post(
      Uri.parse('$baseUrl/customer/local/login'),
      headers: _headers(),
      body: jsonEncode({'email': email, 'password': password}),
    );
    return jsonDecode(response.body);
  } catch (e) {
    return {'error': 'تعذر الاتصال بالسيرفر'};
  }
}

// ── Buyer Google Login ──
static Future<Map<String, dynamic>> buyerGoogleLogin({
  required String idToken,
}) async {
  try {
    final response = await http.post(
      Uri.parse('$baseUrl/customer/google/login'),
      headers: _headers(),
      body: jsonEncode({'id_token': idToken}),
    );
    return jsonDecode(response.body);
  } catch (e) {
    return {'error': 'تعذر الاتصال بالسيرفر'};
  }
}

}