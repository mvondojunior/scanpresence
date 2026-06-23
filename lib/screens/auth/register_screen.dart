import 'package:flutter/material.dart';
import 'package:qr_code_app_soutenance/core/services/auth_services.dart';
import 'package:qr_code_app_soutenance/widgets_components/custom_input.dart';
import 'package:qr_code_app_soutenance/widgets_components/primary_button.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final matriculeController = TextEditingController();

  String role = "student";
  bool isLoading = false;

  Future<void> register() async {

    setState(() => isLoading = true);

    try {

      await AuthService().registerUser(
        name: nameController.text.trim(),
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
        role: role,
        matricule: role == "student"
            ? matriculeController.text.trim()
            : null,
      );

      final loginRole = await AuthService().loginUser(
        email: emailController.text.trim(),
        password: passwordController.text.trim(),
      );

      if (!mounted) return;

      if (loginRole == "admin") {
        Navigator.pushReplacementNamed(context, "/admin");
      } else if (loginRole == "teacher") {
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

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25),

        child: Column(
          children: [

            const SizedBox(height: 60),

            const Text(
              "Créer un compte 🚀",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            CustomInput(
              controller: nameController,
              label: "Nom",
              icon: Icons.person,
            ),

            const SizedBox(height: 15),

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

            const SizedBox(height: 15),

            DropdownButton<String>(
              value: role,
              items: const [
                DropdownMenuItem(value: "student", child: Text("Étudiant")),
                DropdownMenuItem(value: "teacher", child: Text("Professeur")),
              ],
              onChanged: (value) {
                setState(() => role = value!);
              },
            ),

            const SizedBox(height: 15),

            if (role == "student")
              CustomInput(
                controller: matriculeController,
                label: "Matricule",
                icon: Icons.badge,
              ),

            const SizedBox(height: 25),

            PrimaryButton(
              text: "Créer compte",
              isLoading: isLoading,
              onTap: register,
              color: Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}