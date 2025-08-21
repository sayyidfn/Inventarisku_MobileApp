import 'package:flutter/material.dart';
import 'package:inventarisku/views/about_view.dart';
import 'package:inventarisku/views/add_edit_item_view.dart';
import 'dart:ui';

import 'package:inventarisku/views/item_list_view.dart';
import 'package:inventarisku/views/login_view.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.indigo, Colors.blueAccent],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Selamat Datang',
                  style: TextStyle(color: Colors.white70, fontSize: 20),
                ),
                const Text(
                  'Dashboard InventarisKu',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                _buildDashboardButton(
                  context,
                  icon: Icons.list_alt,
                  label: 'Lihat Data Barang',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ItemListView(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                _buildDashboardButton(
                  context,
                  icon: Icons.add_box,
                  label: 'Input Data Barang',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AddEditItemView(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                _buildDashboardButton(
                  context,
                  icon: Icons.info_outline,
                  label: 'Informasi',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AboutView(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 40),
                Center(
                  child: TextButton.icon(
                    icon: const Icon(Icons.exit_to_app, color: Colors.white70),
                    label: const Text(
                      'Keluar',
                      style: TextStyle(color: Colors.white70),
                    ),
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginView(),
                        ),
                        (Route<dynamic> route) => false,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16.0),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: GestureDetector(
          onTap: onPressed,
          child: Container(
            padding: const EdgeInsets.all(20.0),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(51),
              borderRadius: BorderRadius.circular(16.0),
              border: Border.all(color: Colors.white.withAlpha(77)),
            ),
            child: Row(
              children: [
                Icon(icon, color: Colors.white, size: 28),
                const SizedBox(width: 16),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                const Icon(Icons.chevron_right, color: Colors.white70),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
