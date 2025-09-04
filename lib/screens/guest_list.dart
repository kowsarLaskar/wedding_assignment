import 'package:flutter/material.dart';
import '../utils/app_theme.dart'; // Make sure this path is correct

// A simple model for better type safety
class Guest {
  String name;
  RSVPStatus status;

  Guest({required this.name, required this.status});
}

enum RSVPStatus { Confirmed, Declined, Pending }

class GuestListPage extends StatefulWidget {
  const GuestListPage({super.key});

  @override
  State<GuestListPage> createState() => _GuestListPageState();
}

class _GuestListPageState extends State<GuestListPage> {
  // Standalone dummy list of guests, as requested
  final List<Guest> _guests = [
    Guest(name: "Aarav Sharma", status: RSVPStatus.Confirmed),
    Guest(name: "Priya Patel", status: RSVPStatus.Pending),
    Guest(name: "Rohan Mehta", status: RSVPStatus.Declined),
    Guest(name: "Ananya Iyer", status: RSVPStatus.Confirmed),
    Guest(name: "Vikram Singh", status: RSVPStatus.Pending),
    Guest(name: "Saanvi Gupta", status: RSVPStatus.Confirmed),
  ];

  final TextEditingController _nameController = TextEditingController();

  // --- LOGIC METHODS ---

  void _addOrUpdateGuest({int? index}) {
    if (_nameController.text.isNotEmpty) {
      final newName = _nameController.text;
      final newStatus = _selectedStatus;

      setState(() {
        if (index == null) {
          _guests.add(Guest(name: newName, status: newStatus));
        } else {
          _guests[index].name = newName;
          _guests[index].status = newStatus;
        }
      });
      Navigator.pop(context);
    }
  }

  // New method to handle guest deletion with a confirmation dialog
  void _deleteGuest(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        // AlertDialog is automatically styled by the theme in AppTheme
        title: const Text("Confirm Deletion"),
        content: Text(
            "Are you sure you want to remove '${_guests[index].name}' from the guest list?"),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          ElevatedButton(
            child: const Text("Delete"),
            onPressed: () {
              setState(() {
                _guests.removeAt(index);
              });
              Navigator.of(ctx).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // Helper to manage status selection in the modal
  RSVPStatus _selectedStatus = RSVPStatus.Pending;

  void _showGuestModal({int? index}) {
    final bool isEditing = index != null;

    if (isEditing) {
      _nameController.text = _guests[index].name;
      _selectedStatus = _guests[index].status;
    } else {
      _nameController.clear();
      _selectedStatus = RSVPStatus.Pending;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (modalContext, setModalState) {
            return Container(
              padding: EdgeInsets.only(
                top: 24,
                left: 24,
                right: 24,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
              ),
              decoration: const BoxDecoration(
                color: AppTheme.background,
                borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isEditing ? "Edit Guest" : "Add New Guest",
                    style:
                        AppTheme.textTheme.displayLarge?.copyWith(fontSize: 22),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: "Guest Name",
                      prefixIcon: Icon(Icons.person_outline_rounded),
                    ),
                    style: AppTheme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 20),
                  Text("RSVP Status",
                      style: AppTheme.textTheme.titleLarge
                          ?.copyWith(fontSize: 14)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    children: RSVPStatus.values.map((status) {
                      return ChoiceChip(
                        label: Text(status.name),
                        selected: _selectedStatus == status,
                        onSelected: (isSelected) {
                          if (isSelected) {
                            setModalState(() => _selectedStatus = status);
                          }
                        },
                        backgroundColor: AppTheme.white,
                        selectedColor: _getStatusColor(status).withOpacity(0.2),
                        labelStyle: AppTheme.textTheme.bodyLarge?.copyWith(
                          color: _getStatusColor(status),
                          fontWeight: FontWeight.w600,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(
                            color: _selectedStatus == status
                                ? _getStatusColor(status)
                                : AppTheme.textLight.withOpacity(0.2),
                          ),
                        ),
                        showCheckmark: false,
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _addOrUpdateGuest(index: index),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        backgroundColor: AppTheme.accent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(isEditing ? "Save Changes" : "Add Guest"),
                    ),
                  )
                ],
              ),
            );
          },
        );
      },
    );
  }

  // --- UI WIDGET BUILDERS ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          _buildGuestSummary(),
          _buildGuestList(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showGuestModal(),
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
          "Guest List",
          style: AppTheme.textTheme.displayMedium?.copyWith(fontSize: 24),
        ),
        background: Container(
          decoration: const BoxDecoration(gradient: AppTheme.primaryGradient),
        ),
      ),
    );
  }

  SliverToBoxAdapter _buildGuestSummary() {
    final confirmed =
        _guests.where((g) => g.status == RSVPStatus.Confirmed).length;
    final pending = _guests.where((g) => g.status == RSVPStatus.Pending).length;
    final declined =
        _guests.where((g) => g.status == RSVPStatus.Declined).length;

    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        margin: const EdgeInsets.all(20),
        decoration: AppTheme.cardDecoration,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _buildSummaryItem(confirmed, "Confirmed", AppTheme.success),
            _buildSummaryItem(pending, "Pending", Colors.orange.shade600),
            _buildSummaryItem(declined, "Declined", Colors.red.shade500),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryItem(int count, String label, Color color) {
    return Column(
      children: [
        Text(
          count.toString(),
          style: AppTheme.textTheme.displayLarge
              ?.copyWith(fontSize: 24, color: color),
        ),
        const SizedBox(height: 4),
        Text(label,
            style: AppTheme.textTheme.bodySmall?.copyWith(color: color)),
      ],
    );
  }

  SliverPadding _buildGuestList() {
    return SliverPadding(
      padding: const EdgeInsets.fromLTRB(
          20, 0, 20, 80), // Added bottom padding for FAB
      sliver: _guests.isEmpty
          ? SliverFillRemaining(
              child: Center(
                child: Text(
                  "No guests added yet.\nTap the + button to start!",
                  textAlign: TextAlign.center,
                  style: AppTheme.textTheme.bodyMedium,
                ),
              ),
            )
          : SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final guest = _guests[index];
                  return _buildGuestCard(guest, index);
                },
                childCount: _guests.length,
              ),
            ),
    );
  }

  Widget _buildGuestCard(Guest guest, int index) {
    final statusColor = _getStatusColor(guest.status);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: AppTheme.cardDecoration.copyWith(
        border: Border(left: BorderSide(color: statusColor, width: 5)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Text(guest.name, style: AppTheme.textTheme.titleLarge),
        subtitle: Text(
          "RSVP: ${guest.status.name}",
          style: AppTheme.textTheme.bodySmall?.copyWith(color: statusColor),
        ),
        trailing: PopupMenuButton(
          onSelected: (value) {
            if (value == 'edit') {
              _showGuestModal(index: index);
            } else if (value == 'delete') {
              _deleteGuest(index);
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'edit',
              child: Row(children: [
                Icon(Icons.edit_rounded, size: 20),
                SizedBox(width: 8),
                Text("Edit")
              ]),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(children: [
                Icon(Icons.delete_rounded, size: 20),
                SizedBox(width: 8),
                Text("Delete")
              ]),
            ),
          ],
          icon: const Icon(Icons.more_vert_rounded, color: AppTheme.textLight),
        ),
      ),
    );
  }

  Color _getStatusColor(RSVPStatus status) {
    switch (status) {
      case RSVPStatus.Confirmed:
        return AppTheme.success;
      case RSVPStatus.Declined:
        return Colors.red.shade500;
      case RSVPStatus.Pending:
      default:
        return Colors.orange.shade600;
    }
  }
}
