import 'package:flutter/material.dart';
import '../utils/app_theme.dart'; // Make sure this path is correct
// Import your models if they are in a separate file
// import '../models/checklist_item.dart';

// --- MODELS (can be in a separate file) ---
class ChecklistCategory {
  final String title;
  final List<ChecklistItem> items;
  ChecklistCategory({required this.title, required this.items});
}

class ChecklistItem {
  final String task;
  bool isCompleted;
  ChecklistItem({required this.task, this.isCompleted = false});
}
// --- END OF MODELS ---

class WeddingChecklistPage extends StatefulWidget {
  const WeddingChecklistPage({super.key});

  @override
  State<WeddingChecklistPage> createState() => _WeddingChecklistPageState();
}

class _WeddingChecklistPageState extends State<WeddingChecklistPage> {
  // --- DUMMY DATA ---
  final List<ChecklistCategory> _categories = [
    ChecklistCategory(title: "Venue & Vendors", items: [
      ChecklistItem(task: "Finalize guest list count"),
      ChecklistItem(task: "Book wedding venue", isCompleted: true),
      ChecklistItem(
          task: "Hire photographer & videographer", isCompleted: true),
      ChecklistItem(task: "Book caterer"),
      ChecklistItem(task: "Hire DJ/Band"),
    ]),
    ChecklistCategory(title: "Attire & Beauty", items: [
      ChecklistItem(task: "Purchase wedding dress", isCompleted: true),
      ChecklistItem(task: "Select groom's attire"),
      ChecklistItem(task: "Book hair & makeup artists"),
    ]),
    ChecklistCategory(title: "Ceremony & Reception", items: [
      ChecklistItem(task: "Send out invitations"),
      ChecklistItem(task: "Plan ceremony order"),
      ChecklistItem(task: "Order wedding cake", isCompleted: true),
      ChecklistItem(task: "Finalize floral arrangements"),
    ]),
  ];

  // --- LOGIC ---
  void _toggleTask(ChecklistItem item) {
    setState(() {
      item.isCompleted = !item.isCompleted;
    });
  }

  double get _overallProgress {
    int totalTasks = 0;
    int completedTasks = 0;
    for (var category in _categories) {
      totalTasks += category.items.length;
      completedTasks += category.items.where((item) => item.isCompleted).length;
    }
    return totalTasks == 0 ? 0 : completedTasks / totalTasks;
  }

  // --- UI WIDGET BUILDERS ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          _buildProgressCard(),
          _buildChecklist(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {/* TODO: Implement _showAddTaskModal */},
        backgroundColor: AppTheme.accent,
        child: const Icon(Icons.add, color: AppTheme.white),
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
          "Wedding Checklist",
          style: AppTheme.textTheme.displayMedium?.copyWith(fontSize: 24),
        ),
        background: Container(
          decoration: const BoxDecoration(gradient: AppTheme.primaryGradient),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildProgressCard() {
    int totalTasks = _categories.fold(0, (sum, cat) => sum + cat.items.length);
    int completedTasks = _categories.fold(
        0, (sum, cat) => sum + cat.items.where((i) => i.isCompleted).length);

    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.cardDecoration,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Your Progress",
              style: AppTheme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: _overallProgress,
                      minHeight: 10,
                      backgroundColor: AppTheme.accent.withOpacity(0.1),
                      valueColor: const AlwaysStoppedAnimation(AppTheme.accent),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  "${(_overallProgress * 100).toInt()}%",
                  style: AppTheme.textTheme.titleLarge
                      ?.copyWith(color: AppTheme.accent),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              "$completedTasks of $totalTasks tasks completed",
              style: AppTheme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  SliverList _buildChecklist() {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final category = _categories[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category Header
                Padding(
                  padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
                  child: Text(
                    category.title,
                    style:
                        AppTheme.textTheme.displayLarge?.copyWith(fontSize: 20),
                  ),
                ),
                // Task Items
                ...category.items.map((item) => _buildTaskItem(item)).toList(),
              ],
            ),
          );
        },
        childCount: _categories.length,
      ),
    );
  }

  Widget _buildTaskItem(ChecklistItem item) {
    return GestureDetector(
      onTap: () => _toggleTask(item),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: AppTheme.cardDecoration.copyWith(
          color: item.isCompleted
              ? AppTheme.accent.withOpacity(0.05)
              : AppTheme.white,
        ),
        child: Row(
          children: [
            // Custom Animated Checkbox
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: item.isCompleted ? AppTheme.accent : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: item.isCompleted
                      ? AppTheme.accent
                      : AppTheme.textLight.withOpacity(0.5),
                  width: 2,
                ),
              ),
              child: item.isCompleted
                  ? const Icon(Icons.check, color: AppTheme.white, size: 16)
                  : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                item.task,
                style: AppTheme.textTheme.bodyLarge?.copyWith(
                  decoration: item.isCompleted
                      ? TextDecoration.lineThrough
                      : TextDecoration.none,
                  color:
                      item.isCompleted ? AppTheme.textLight : AppTheme.textDark,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
