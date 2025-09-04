import 'package:assignment_wedding_venue/screens/login_page.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../utils/app_theme.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  // --- LOGOUT LOGIC ---
  Future<void> _logout(BuildContext context) async {
    // Clear the login state
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);

    // Navigate to login screen and remove all previous routes
    if (context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (Route<dynamic> route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          _buildProfileContent(context),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS ---

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 240,
      pinned: true,
      stretch: true,
      backgroundColor: AppTheme.accent,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        titlePadding: const EdgeInsets.only(bottom: 16),
        title: Text(
          "Kowsar",
          style: AppTheme.textTheme.displayMedium?.copyWith(fontSize: 24),
        ),
        background: Container(
          decoration: const BoxDecoration(gradient: AppTheme.primaryGradient),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: AppTheme.white,
                child: Icon(Icons.person_rounded,
                    size: 50, color: AppTheme.accent),
              ),
              const SizedBox(height: 12),
              Text(
                "kowsar.dev@example.com",
                style: AppTheme.textTheme.bodyMedium
                    ?.copyWith(color: AppTheme.white.withOpacity(0.8)),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildProfileContent(BuildContext context) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            _buildProfileInfoCard(
              title: "Contact Information",
              children: [
                _buildInfoTile(
                    icon: Icons.phone_rounded,
                    title: "Phone Number",
                    subtitle: "+91 123 456 7890"),
                const Divider(),
                _buildInfoTile(
                    icon: Icons.location_on_rounded,
                    title: "Address",
                    subtitle: "123 Dream Avenue, Celebration City"),
              ],
            ),
            const SizedBox(height: 20),
            _buildProfileInfoCard(
              title: "Account Details",
              children: [
                _buildInfoTile(
                    icon: Icons.event_rounded,
                    title: "Member Since",
                    subtitle: "January 2024"),
                const Divider(),
                _buildInfoTile(
                    icon: Icons.shield_rounded,
                    title: "Privacy Settings",
                    subtitle: "Manage your account privacy",
                    showArrow: true),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.logout_rounded, color: Colors.red),
                label:
                    const Text("Logout", style: TextStyle(color: Colors.red)),
                onPressed: () => _logout(context),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Colors.red),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileInfoCard(
      {required String title, required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTheme.textTheme.headlineSmall),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }

  Widget _buildInfoTile(
      {required IconData icon,
      required String title,
      required String subtitle,
      bool showArrow = false}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppTheme.accent),
      title: Text(title, style: AppTheme.textTheme.bodyLarge),
      subtitle: Text(subtitle, style: AppTheme.textTheme.bodySmall),
      trailing: showArrow
          ? const Icon(Icons.arrow_forward_ios_rounded,
              size: 16, color: AppTheme.textLight)
          : null,
    );
  }
}
