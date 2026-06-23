import 'package:flutter/material.dart';
import 'package:qr_code_app_soutenance/core/services/auth_services.dart';
import 'package:qr_code_app_soutenance/widgets_components/custom_input.dart';
import 'package:qr_code_app_soutenance/widgets_components/primary_button.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> login() async {

    setState(() => isLoading = true);

    try {

      final role = await AuthService().loginUser(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!mounted) return;

      if (role == "admin") {
        Navigator.pushReplacementNamed(context, "/admin");
      } else if (role == "teacher") {
        Navigator.pushReplacementNamed(context, "/teacher");
      } else {
        Navigator.pushReplacementNamed(context, "/student");
      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Erreur: $e")),
      );

    } finally {

      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: Padding(
        padding: const EdgeInsets.all(25),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            const Text(
              "Bienvenue 👋",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            CustomInput(
              controller: emailController,
              label: "Email",
              icon: Icons.email,
            ),

            const SizedBox(height: 15),

            CustomInput(
              controller: passwordController,
              label: "Mot de passe",
              icon: Icons.lock,
              obscureText: true,
            ),

            const SizedBox(height: 25),

            PrimaryButton(
              text: "Se connecter",
              isLoading: isLoading,
              onTap: login,
            ),

            const SizedBox(height: 15),

            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, "/register");
              },
              child: const Text("Créer un compte"),
            ),
          ],
        ),
      ),
    );
  }
}