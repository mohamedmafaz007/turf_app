import 'package:flutter/material.dart';
import '../utils/theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgBlack,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 60),
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 130,
                    height: 130,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.bgCard, width: 5),
                      image: const DecorationImage(
                        image: NetworkImage('https://ui-avatars.com/api/?name=Mohamed+Mafaz&background=4ADE80&color=000&size=200'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Mohamed Mafaz', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: Colors.white)),
            const Text('MVP Member Since 2024', style: TextStyle(color: AppColors.textGray, fontSize: 15)),
            const SizedBox(height: 40),
            _buildProfileItem('Match Statistics', Icons.bar_chart),
            _buildProfileItem('Payment History', Icons.payment),
            _buildProfileItem('Notification Settings', Icons.notifications_outlined),
            _buildProfileItem('Help Center', Icons.help_outline),
            _buildProfileItem('Logout', Icons.logout, isLogout: true),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileItem(String title, IconData icon, {bool isLogout = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: isLogout ? AppColors.danger : AppColors.textGray, size: 20),
              const SizedBox(width: 16),
              Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: isLogout ? AppColors.danger : Colors.white)),
            ],
          ),
          const Icon(Icons.chevron_right, color: AppColors.textGray, size: 20),
        ],
      ),
    );
  }
}
