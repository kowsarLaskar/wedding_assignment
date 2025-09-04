import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WeddingChecklistPage extends StatefulWidget {
  const WeddingChecklistPage({super.key});

  @override
  State<WeddingChecklistPage> createState() => _WeddingChecklistPageState();
}

class _WeddingChecklistPageState extends State<WeddingChecklistPage> {
  // Sample checklist data
  List<Map<String, dynamic>> tasks = [
    {"title": "Book Venue", "isDone": false},
    {"title": "Hire Photographer", "isDone": false},
    {"title": "Catering Service", "isDone": false},
    {"title": "Mehendi Night Arrangement", "isDone": false},
    {"title": "Sangeet Preparation", "isDone": false},
    {"title": "Honeymoon Booking", "isDone": false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Wedding Checklist",
          style: GoogleFonts.playfairDisplay(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: const Color(0xFFFFD700), // Gold
          ),
        ),
        backgroundColor: Colors.black.withOpacity(0.7),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView.builder(
          itemCount: tasks.length,
          itemBuilder: (context, index) {
            final task = tasks[index];
            return Card(
              color: Colors.white.withOpacity(0.85),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Color(0xFFFFD700), width: 1),
              ),
              child: ListTile(
                leading: Checkbox(
                  activeColor: const Color(0xFFD291BC), // soft pink
                  checkColor: Colors.white,
                  value: task["isDone"],
                  onChanged: (value) {
                    setState(() {
                      task["isDone"] = value!;
                    });
                  },
                ),
                title: Text(
                  task["title"],
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    decoration: task["isDone"]
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: task["isDone"] ? Colors.grey : Colors.black87,
                  ),
                ),
                trailing: const Icon(Icons.edit, color: Color(0xFFD291BC)),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFD291BC),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          // Later we’ll add functionality to add new tasks
        },
      ),
    );
  }
}
