import 'package:assignment_wedding_venue/models/event.dart';
import 'package:assignment_wedding_venue/models/feature.dart';
import 'package:assignment_wedding_venue/screens/check_list.dart';
import 'package:assignment_wedding_venue/screens/login_page.dart';
import 'package:shared_preferences/shared_preferences.dart'; // Add this import
import 'budget_calc.dart';
import 'guest_list.dart';
import 'pofile.dart';
import 'venue_page.dart';
import 'package:assignment_wedding_venue/widgets/feature_card.dart';
import 'package:assignment_wedding_venue/widgets/event_card.dart';
import 'package:flutter/material.dart';
import 'package:assignment_wedding_venue/utils/app_theme.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    const HomePageContent(),
    const VenuePage(),
    const GuestListPage(),
    const ProfilePage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // --- ADDED LOGOUT LOGIC ---
  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);

    if (mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (Route<dynamic> route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: _buildDrawer(context),
      body: _pages[_selectedIndex],
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
            decoration: const BoxDecoration(
              gradient: AppTheme.primaryGradient,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: AppTheme.white,
                  child: Icon(Icons.person_rounded,
                      size: 32, color: AppTheme.accent),
                ),
                const SizedBox(height: 16),
                Text("Kowsar",
                    style: AppTheme.textTheme.displayMedium
                        ?.copyWith(fontSize: 22)),
                Text(
                  "Plan your big day!",
                  style: AppTheme.textTheme.bodyMedium
                      ?.copyWith(color: AppTheme.white.withOpacity(0.8)),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                _buildDrawerItem(context, Icons.home_rounded, "Home",
                    () => _onItemTapped(0)),
                _buildDrawerItem(context, Icons.location_city_rounded, "Venues",
                    () => _onItemTapped(1)),
                _buildDrawerItem(context, Icons.group_rounded, "Guests",
                    () => _onItemTapped(2)),
                _buildDrawerItem(context, Icons.person_rounded, "Profile",
                    () => _onItemTapped(3)),
                const Divider(height: 32),
                _buildDrawerItem(
                    context, Icons.calculate_rounded, "Budget Calculator", () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const BudgetCalculatorPage()));
                }),
                _buildDrawerItem(
                    context, Icons.checklist_rtl_rounded, "Checklist", () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const WeddingChecklistPage()));
                }),
                const Divider(height: 32),
                // FIXED: Connected the logout function
                _buildDrawerItem(
                    context, Icons.logout_rounded, "Logout", _logout,
                    color: Colors.red.shade400),
              ],
            ),
          )
        ],
      ),
    );
  }

  // --- Other build methods are unchanged (collapsed) ---
  Widget _buildDrawerItem(
      BuildContext context, IconData icon, String title, VoidCallback onTap,
      {Color? color}) {
    return ListTile(
      leading: Icon(icon, color: color ?? AppTheme.accent, size: 22),
      title: Text(title,
          style: AppTheme.textTheme.bodyLarge
              ?.copyWith(color: color ?? AppTheme.textDark)),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
      contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      horizontalTitleGap: 8,
    );
  }

  Widget _buildBottomNavigationBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.accent.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, -5),
          )
        ],
      ),
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.home_rounded), label: "Home"),
            BottomNavigationBarItem(
                icon: Icon(Icons.location_city_rounded), label: "Venues"),
            BottomNavigationBarItem(
                icon: Icon(Icons.group_rounded), label: "Guests"),
            BottomNavigationBarItem(
                icon: Icon(Icons.person_rounded), label: "Profile"),
          ],
        ),
      ),
    );
  }
}

class HomePageContent extends StatelessWidget {
  const HomePageContent({super.key});

  @override
  Widget build(BuildContext context) {
    // Data is unchanged
    final features = [
      FeatureModel(title: "Venue", icon: "assets/icons/venue.png"),
      FeatureModel(title: "Dress", icon: "assets/icons/dress.png"),
      FeatureModel(title: "Cake", icon: "assets/icons/cake (1).png"),
      FeatureModel(title: "Music", icon: "assets/icons/music.png"),
      FeatureModel(
          title: "Photo", icon: "assets/icons/wedding-photography.png"),
      FeatureModel(title: "Food", icon: "assets/icons/food.png"),
      FeatureModel(title: "Supplier", icon: "assets/icons/supplier.png"),
      FeatureModel(title: "Makeup", icon: "assets/icons/make-up.png"),
    ];
    final recentEvents = [
      EventModel(
          title: "Caroline & Ethan",
          dateLocation: "5 Mar • Grandview",
          image: "assets/images/recent.jpg"),
      EventModel(
          title: "Paul & Jesi",
          dateLocation: "12 Apr • Kingston",
          image: "assets/images/recent2.jpg"),
    ];

    return CustomScrollView(
      slivers: [
        _buildAppBar(context),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          sliver: SliverList(
            delegate: SliverChildListDelegate(
              [
                const SizedBox(height: 12),
                _buildCombinedChecklistCard(context),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: _buildSectionHeader("Plan Your Day",
                      subtitle: "Everything you need"),
                ),
                const SizedBox(height: 10),
                GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.9,
                  ),
                  itemCount: features.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final feature = features[index];
                    return FeatureCard(
                      title: feature.title,
                      onTap: () {},
                      iconPath: feature.icon,
                      gradient: AppTheme.featureCardGradients[
                          index % AppTheme.featureCardGradients.length],
                    );
                  },
                ),
                const SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: _buildSectionHeader("Recent Weddings",
                      subtitle: "Get inspired by others", showViewAll: true),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 155,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: recentEvents.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final event = recentEvents[index];
                      return SizedBox(
                        width: MediaQuery.of(context).size.width * 0.6,
                        child: EventCard(
                            title: event.title,
                            dateLocation: event.dateLocation,
                            image: event.image),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 100,
      pinned: true,
      backgroundColor: AppTheme.accent,
      leading: IconButton(
        icon: const Icon(Icons.menu_rounded, color: AppTheme.white),
        onPressed: () => Scaffold.of(context).openDrawer(),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 12.0),
          child: IconButton(
            icon: const Icon(Icons.calculate_rounded, color: AppTheme.white),
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const BudgetCalculatorPage()));
            },
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: const EdgeInsets.only(left: 50, bottom: 12),
        title: Text(
          "Hi Kowsar 👋",
          style: AppTheme.textTheme.displayMedium?.copyWith(fontSize: 22),
        ),
        background: Container(
          decoration: const BoxDecoration(gradient: AppTheme.primaryGradient),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title,
      {String? subtitle, bool showViewAll = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.baseline,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Text(title,
                style: AppTheme.textTheme.displayLarge?.copyWith(fontSize: 20)),
            if (showViewAll)
              Text("View All", style: AppTheme.textTheme.labelSmall),
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(subtitle, style: AppTheme.textTheme.bodyMedium),
        ],
      ],
    );
  }

  Widget _buildCombinedChecklistCard(BuildContext context) {
    const totalTasks = 20;
    const completedTasks = 12;
    const pendingTasks = totalTasks - completedTasks;
    final progress = completedTasks / totalTasks;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const WeddingChecklistPage()),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Wedding Checklist",
                style:
                    AppTheme.textTheme.headlineSmall?.copyWith(fontSize: 16)),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildTaskCounter(
                  context,
                  count: completedTasks,
                  label: "Completed",
                  icon: Icons.check_circle_rounded,
                  color: AppTheme.success,
                ),
                const SizedBox(width: 16),
                _buildTaskCounter(
                  context,
                  count: pendingTasks,
                  label: "Pending",
                  icon: Icons.hourglass_top_rounded,
                  color: Colors.orange.shade600,
                ),
                const Spacer(),
                SizedBox(
                  width: 50,
                  height: 50,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: progress,
                        strokeWidth: 6,
                        backgroundColor: AppTheme.accent.withOpacity(0.1),
                        valueColor:
                            const AlwaysStoppedAnimation(AppTheme.accent),
                      ),
                      Center(
                        child: Text(
                          "${(progress * 100).toInt()}%",
                          style: AppTheme.textTheme.titleLarge
                              ?.copyWith(fontSize: 12, color: AppTheme.accent),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTaskCounter(
    BuildContext context, {
    required int count,
    required String label,
    required IconData icon,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(icon, color: color, size: 28),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(count.toString(), style: AppTheme.textTheme.titleLarge),
            Text(label, style: AppTheme.textTheme.bodySmall),
          ],
        )
      ],
    );
  }
}
