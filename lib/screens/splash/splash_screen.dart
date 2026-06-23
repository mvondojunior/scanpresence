import 'package:flutter/material.dart';
import 'package:qr_code_app_soutenance/core/services/auth_services.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    _checkUser();
  }

  Future<void> _checkUser() async {

    await Future.delayed(const Duration(seconds: 2));

    final user = AuthService().currentUser;

    // ❌ Aucun utilisateur connecté
    if (user == null) {
      if (!mounted) return;
      Navigator.pushReplacementNamed(context, "/login");
      return;
    }

    try {

      // 🔍 Récupération du rôle dans Firestore
      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .get();

      if (!doc.exists) {
        if (!mounted) return;
        Navigator.pushReplacementNamed(context, "/login");
        return;
      }

      String role = doc["role"];

      if (!mounted) return;

      // 🚀 REDIRECTION SELON ROLE
      if (role == "admin") {
        Navigator.pushReplacementNamed(context, "/admin");
      }
      else if (role == "teacher") {
        Navigator.pushReplacementNamed(context, "/teacher");
      }
      else {
        Navigator.pushReplacementNamed(context, "/student");
      }

    } catch (e) {

      if (!mounted) return;

      Navigator.pushReplacementNamed(context, "/login");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      backgroundColor: const Color(0xFFF5F7FB),

      body: const Center(

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(
              Icons.qr_code_2,
              size: 80,
              color: Colors.blue,
            ),

            SizedBox(height: 20),

            Text(
              "ScanPresence",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 20),

            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}