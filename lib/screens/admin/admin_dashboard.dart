import 'package:flutter/material.dart';
import 'package:qr_code_app_soutenance/core/services/auth_services.dart';
import 'package:qr_code_app_soutenance/widgets_components/app_drawer.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(
        role: "admin",
      ),
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        title: const Text("Dashboard Administrateur"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.redAccent,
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
                color: Colors.redAccent,
                borderRadius: BorderRadius.circular(20),
              ),

              child: const Row(
                children: [

                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.admin_panel_settings,
                      size: 30,
                    ),
                  ),

                  SizedBox(width: 15),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Text(
                        "Bienvenue",
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),

                      Text(
                        "Administrateur",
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
              "Gestion de la plateforme",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // GESTION ETUDIANTS
            _buildCard(
              icon: Icons.school,
              title: "Étudiants",
              subtitle: "Gérer les étudiants",
              color: Colors.blue,
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // GESTION PROFS
            _buildCard(
              icon: Icons.person,
              title: "Enseignants",
              subtitle: "Gérer les enseignants",
              color: Colors.green,
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // STATISTIQUES
            _buildCard(
              icon: Icons.analytics,
              title: "Statistiques",
              subtitle: "Consulter les statistiques",
              color: Colors.orange,
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // PARAMETRES
            _buildCard(
              icon: Icons.settings,
              title: "Paramètres",
              subtitle: "Configuration de l'application",
              color: Colors.purple,
              onTap: () {},
            ),

            const SizedBox(height: 15),

            // DECONNEXION
            _buildCard(
              icon: Icons.logout,
              title: "Déconnexion",
              subtitle: "Quitter la session",
              color: Colors.red,
              onTap: () {

                // TODO logout
              },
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
            ),
          ],
        ),

        child: Row(
          children: [

            CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              child: Icon(
                icon,
                color: color,
              ),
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