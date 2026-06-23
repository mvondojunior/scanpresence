import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:qr_code_app_soutenance/screens/splash/splash_screen.dart';
import 'package:qr_code_app_soutenance/screens/student/student_dashboard.dart';
import 'package:qr_code_app_soutenance/screens/teacher/teacher_dashboard.dart';
import 'package:qr_code_app_soutenance/screens/teacher/generate_qr_screen.dart';
import 'package:qr_code_app_soutenance/screens/student/scan_qr_screen.dart';

import 'firebase_options.dart';
import 'package:qr_code_app_soutenance/core/services/notification_service.dart';
import 'package:qr_code_app_soutenance/core/services/auth_services.dart';
import 'package:qr_code_app_soutenance/screens/auth/login_screen.dart';
import 'package:qr_code_app_soutenance/screens/auth/register_screen.dart';
import 'package:qr_code_app_soutenance/screens/admin/admin_dashboard.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await NotificationService().initialize();

  runApp(const ScanPresence());
}

class ScanPresence extends StatelessWidget {
  const ScanPresence({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        fontFamily: 'Roboto',
      ),

      home: const SplashScreen(),

      routes: {
        '/login': (context) => const LoginScreen(),
        '/student': (context) => const StudentDashboard(),
        '/teacher': (context) => const TeacherDashboard(),
          '/register': (context) => const RegisterScreen(),
        '/admin': (context) => const AdminDashboard(),
        '/generate_qr': (context) => const GenerateQrScreen(),
        '/scan_qr': (context) => const ScanQrScreen(),
      },
    );
  }
}