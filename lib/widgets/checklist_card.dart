import 'package:flutter/material.dart';

class ChecklistCard extends StatefulWidget {
  final List<String> tasks;
  final bool previewMode;

  const ChecklistCard({
    super.key,
    required this.tasks,
    this.previewMode = true, // Default: preview mode for HomePage
  });

  @override
  State<ChecklistCard> createState() => _ChecklistCardState();
}

class _ChecklistCardState extends State<ChecklistCard> {
  late List<String> _tasks;

  @override
  void initState() {
    super.initState();
    _tasks = List.from(widget.tasks);
  }

  void _addTask(String task) {
    setState(() {
      _tasks.add(task);
    });
  }

  void _editTask(int index, String updatedTask) {
    setState(() {
      _tasks[index] = updatedTask;
    });
  }

  void _showTaskDialog({int? index}) {
    final TextEditingController controller = TextEditingController(
      text: index != null ? _tasks[index] : "",
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(ctx).viewInsets.bottom,
          left: 16,
          right: 16,
          top: 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              index == null ? "Add Task" : "Edit Task",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                hintText: "Enter task...",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFD291BC),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                if (controller.text.trim().isNotEmpty) {
                  if (index == null) {
                    _addTask(controller.text.trim());
                  } else {
                    _editTask(index, controller.text.trim());
                  }
                  Navigator.pop(ctx);
                }
              },
              child: Text(index == null ? "Add" : "Save"),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayedTasks =
        widget.previewMode && _tasks.length > 3 ? _tasks.sublist(0, 3) : _tasks;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      shadowColor: Colors.grey.shade300,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Wedding Checklist ✨",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                if (!widget.previewMode)
                  IconButton(
                    icon:
                        const Icon(Icons.add_circle, color: Color(0xFFD291BC)),
                    onPressed: () => _showTaskDialog(),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // Task List
            ...displayedTasks.asMap().entries.map((entry) {
              final index = entry.key;
              final task = entry.value;
              return ListTile(
                dense: true,
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.check_circle_outline,
                    color: Color(0xFFD291BC)),
                title: Text(task),
                trailing: !widget.previewMode
                    ? IconButton(
                        icon: const Icon(Icons.edit, color: Colors.grey),
                        onPressed: () => _showTaskDialog(index: index),
                      )
                    : null,
              );
            }),

            // View More Button in Preview Mode
            if (widget.previewMode && _tasks.length > 3)
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Scaffold(
                          appBar: AppBar(
                            title: const Text("Full Checklist"),
                          ),
                          body: Padding(
                            padding: const EdgeInsets.all(16),
                            child: ChecklistCard(
                              tasks: _tasks,
                              previewMode: false,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  child: const Text(
                    "View More →",
                    style: TextStyle(
                      color: Color(0xFFD291BC),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
