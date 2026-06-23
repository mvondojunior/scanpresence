import 'package:flutter/material.dart';
import 'package:qr_code_app_soutenance/core/services/auth_services.dart';

class AppDrawer extends StatelessWidget {

  final String role;

  const AppDrawer({
    super.key,
    required this.role,
  });

  @override
  Widget build(BuildContext context) {

    return Drawer(

      child: Column(

        children: [

          UserAccountsDrawerHeader(
            accountName: Text(role.toUpperCase()),
            accountEmail: const Text(
              "Utilisateur connecté",
            ),

            currentAccountPicture: const CircleAvatar(
              child: Icon(
                Icons.person,
                size: 40,
              ),
            ),
          ),

          // DASHBOARD
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text("Dashboard"),
            onTap: () {
              Navigator.pop(context);
            },
          ),

          // PROFIL
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text("Profil"),
            onTap: () {
              // Plus tard
            },
          ),

          // PARAMETRES
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text("Paramètres"),
            onTap: () {
              // Plus tard
            },
          ),

          const Spacer(),

          const Divider(),

          // LOGOUT
          ListTile(
            leading: const Icon(
              Icons.logout,
              color: Colors.red,
            ),

            title: const Text(
              "Déconnexion",
              style: TextStyle(
                color: Colors.red,
              ),
            ),

            onTap: () async {

              await AuthService().logout();

              if (!context.mounted) return;

              Navigator.pushNamedAndRemoveUntil(
                context,
                "/login",
                    (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}