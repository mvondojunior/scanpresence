import 'package:flutter/material.dart';
import 'package:qr_code_app_soutenance/widgets_components/app_drawer.dart';

class TeacherDashboard extends StatelessWidget {
  const TeacherDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(
        role: "teacher",
      ),

      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text("Dashboard Professeur"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.deepPurple,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const SizedBox(height: 20),

            // HEADER
            Container(
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.circular(20),
              ),

              child: const Row(
                children: [

                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.school, size: 30),
                  ),

                  SizedBox(width: 15),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Bienvenue",
                        style: TextStyle(color: Colors.white70),
                      ),
                      Text(
                        "Professeur",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Gestion de classe",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // CARD 1 - GENERER QR
            _buildCard(
              icon: Icons.qr_code,
              title: "Générer QR Code",
              subtitle: "Créer une session de présence",
              color: Colors.blue,
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // CARD 2 - PRESENCE LIST
            _buildCard(
              icon: Icons.list,
              title: "Liste de présence",
              subtitle: "Voir les étudiants présents",
              color: Colors.green,
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // CARD 3 - STATISTIQUES
            _buildCard(
              icon: Icons.analytics,
              title: "Statistiques",
              subtitle: "Analyse des présences",
              color: Colors.orange,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }

  static Widget _buildCard({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,

      child: Container(
        padding: const EdgeInsets.all(15),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 10,
              spreadRadius: 2,
            )
          ],
        ),

        child: Row(
          children: [

            CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, color: color),
            ),

            const SizedBox(width: 15),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(subtitle),
              ],
            ),
          ],
        ),
      ),
    );
  }
}