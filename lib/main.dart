import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:untitled/ui/buyer_login_screen%20.dart';
import 'package:untitled/ui/buyer_onboarding1.dart';
import 'package:untitled/ui/buyer_onboarding2.dart';
import 'package:untitled/ui/buyer_onboarding3.dart';
import 'package:untitled/ui/buyer_register_screen%20.dart';
import 'package:untitled/ui/forgot_password_screen.dart';
import 'package:untitled/ui/gaza_portal_screen.dart';
import 'package:untitled/ui/new_password_screen.dart';
import 'package:untitled/ui/prouducts_screen.dart';
import 'package:untitled/ui/seller_dashboard_screen.dart';
import 'package:untitled/ui/seller_login_screen.dart';
import 'package:untitled/ui/seller_onboarding1.dart';
import 'package:untitled/ui/seller_onboarding2.dart';
import 'package:untitled/ui/seller_onboarding3.dart';
import 'package:untitled/ui/seller_register_screen.dart';
import 'package:untitled/ui/splash_screen.dart';
import 'package:untitled/ui/verify_code_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/splash',
      routes: {
        '/splash':(context) => const SplashScreen(),
        '/': (context) => const GazaPortalScreen(),
        '/seller-onboarding1': (context) => const SellerOnboarding1Screen(),
         '/seller-onboarding2': (context) => const SellerOnboarding2Screen(),
           '/seller-onboarding3': (context) => const SellerOnboarding3Screen(),
        '/seller_register': (context) => const SellerRegisterScreen(),
        '/verify_code': (context) => const VerifyCodeScreen(),
        '/seller_dashboard':(context) => const SellerDashboardScreen(),
        '/buyer-onboarding1': (context) => const BuyerOnboarding1Screen(),
        '/buyer-onboarding2': (context) =>  BuyerOnboarding2Screen(),
        '/buyer-onboarding3': (context) =>  BuyerOnboarding3Screen(),
        '/buyer_register': (context) => const BuyerRegisterScreen(),
        '/buyer_login': (context) => const BuyerLoginScreen(),
        '/seller_login': (context) => const SellerLoginScreen(),
        '/products': (context) => const ProductsScreen(),
        '/forgot_password': (context) => const ForgotPasswordScreen(),
        '/new_password': (context) => const NewPasswordScreen(),
      },
    );
  }
}
