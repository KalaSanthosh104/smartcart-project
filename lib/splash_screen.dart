import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login_screen.dart';
import 'home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();

    _startSplashTimer();
  }

  Future<void> _startSplashTimer() async {
    // Ensure splash builds first
    await Future.delayed(const Duration(milliseconds: 300));

    debugPrint("⏳ Splash started...");
    await Future.delayed(const Duration(seconds: 3));
    debugPrint("✅ 3 seconds done, checking login status...");

    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
      debugPrint("🔍 isLoggedIn: $isLoggedIn");

      if (!mounted) return;

      if (isLoggedIn) {
        debugPrint("➡️ Navigating to HomePage...");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomePage()),
        );
      } else {
        debugPrint("➡️ Navigating to LoginScreen...");
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
    } catch (e) {
      debugPrint("❌ Splash error: $e");
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), // Light blue background
      body: Center(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ✅ App Logo Image
              Container(
                height: 130,
                width: 130,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.blue[50],
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/smartcart_logo.png',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stack) {
                      // fallback icon if image missing
                      return const Icon(Icons.shopping_cart,
                          size: 70, color: Colors.blueAccent);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // ✅ App Name
              const Text(
                "SmartCart",
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueAccent,
                  letterSpacing: 1.0,
                ),
              ),

              const SizedBox(height: 10),

              // ✅ Description
              const Text(
                "Comprehensive Analysis and Market Comparison",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                  fontWeight: FontWeight.w400,
                ),
              ),

              const SizedBox(height: 40),

              // ✅ Loading indicator
              const CircularProgressIndicator(
                strokeWidth: 3,
                color: Colors.blueAccent,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
