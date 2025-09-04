import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // For currency formatting
import '../utils/app_theme.dart'; // Make sure this path is correct

class BudgetCalculatorPage extends StatefulWidget {
  const BudgetCalculatorPage({super.key});

  @override
  State<BudgetCalculatorPage> createState() => _BudgetCalculatorPageState();
}

class _BudgetCalculatorPageState extends State<BudgetCalculatorPage> {
  final TextEditingController _budgetController = TextEditingController();
  double _totalBudget = 0.0;

  // Define budget categories with percentages and icons
  final List<Map<String, dynamic>> _budgetSplit = [
    {'category': 'Venue', 'percent': 0.40, 'icon': Icons.location_city_rounded},
    {
      'category': 'Catering',
      'percent': 0.30,
      'icon': Icons.restaurant_menu_rounded
    },
    {'category': 'Décor', 'percent': 0.15, 'icon': Icons.local_florist_rounded},
    {'category': 'Attire', 'percent': 0.10, 'icon': Icons.checkroom_rounded},
    {'category': 'Other', 'percent': 0.05, 'icon': Icons.more_horiz_rounded},
  ];

  @override
  void initState() {
    super.initState();
    _budgetController.addListener(() {
      setState(() {
        _totalBudget = double.tryParse(_budgetController.text) ?? 0.0;
      });
    });
  }

  @override
  void dispose() {
    _budgetController.dispose();
    super.dispose();
  }

  // --- UI WIDGET BUILDERS ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          _buildBudgetInput(),
          _buildBudgetBreakdown(),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      pinned: true,
      backgroundColor: AppTheme.accent,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
        title: Text(
          "Budget Planner",
          style: AppTheme.textTheme.displayMedium?.copyWith(fontSize: 24),
        ),
        background: Container(
          decoration: const BoxDecoration(gradient: AppTheme.primaryGradient),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildBudgetInput() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        margin: const EdgeInsets.all(20),
        decoration: AppTheme.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Your Total Wedding Budget",
                style: AppTheme.textTheme.headlineSmall),
            TextField(
              controller: _budgetController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              style: AppTheme.textTheme.displayLarge
                  ?.copyWith(fontSize: 40, color: AppTheme.accent),
              decoration: InputDecoration(
                hintText: "0",
                prefixText: "₹ ",
                prefixStyle: AppTheme.textTheme.displayLarge
                    ?.copyWith(fontSize: 40, color: AppTheme.accent),
                hintStyle: AppTheme.textTheme.displayLarge?.copyWith(
                    fontSize: 40, color: AppTheme.textLight.withOpacity(0.4)),
                border: InputBorder.none,
              ),
            ),
          ],
        ),
      ),
    );
  }

  SliverPadding _buildBudgetBreakdown() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      sliver: _totalBudget <= 0
          ? _buildEmptyState()
          : SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final item = _budgetSplit[index];
                  return _buildBreakdownCard(
                    title: item['category'],
                    percentage: item['percent'],
                    icon: item['icon'],
                    totalBudget: _totalBudget,
                  );
                },
                childCount: _budgetSplit.length,
              ),
            ),
    );
  }

  SliverFillRemaining _buildEmptyState() {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.calculate_rounded,
                size: 60, color: AppTheme.textLight.withOpacity(0.3)),
            const SizedBox(height: 16),
            Text(
              "Enter your budget to see the magic!",
              style: AppTheme.textTheme.bodyMedium,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBreakdownCard({
    required String title,
    required double percentage,
    required IconData icon,
    required double totalBudget,
  }) {
    final currencyFormatter =
        NumberFormat.currency(locale: 'en_IN', symbol: '₹', decimalDigits: 0);
    final amount = totalBudget * percentage;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: AppTheme.accent),
              const SizedBox(width: 12),
              Text(title, style: AppTheme.textTheme.titleLarge),
              const Spacer(),
              Text(
                currencyFormatter.format(amount),
                style: AppTheme.textTheme.titleLarge
                    ?.copyWith(color: AppTheme.accent),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Custom animated progress bar
          LayoutBuilder(
            builder: (context, constraints) {
              return Stack(
                children: [
                  Container(
                    height: 8,
                    decoration: BoxDecoration(
                      color: AppTheme.accent.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeOutCubic,
                    height: 8,
                    width: constraints.maxWidth * percentage,
                    decoration: BoxDecoration(
                      gradient: AppTheme.primaryGradient,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              "${(percentage * 100).toStringAsFixed(0)}% of Budget",
              style: AppTheme.textTheme.bodySmall,
            ),
          ),
        ],
      ),
    );
  }
}
