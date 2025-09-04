import 'package:flutter/material.dart';
import '../models/venue.dart';
import '../utils/app_theme.dart';

class VenuePage extends StatefulWidget {
  const VenuePage({super.key});

  @override
  State<VenuePage> createState() => _VenuePageState();
}

class _VenuePageState extends State<VenuePage> {
  // Dummy data updated with rating and features
  final List<Venue> allVenues = [
    Venue(
      name: "Grand Palace",
      location: "Mumbai",
      priceRange: "₹8L - ₹15L",
      capacity: 500,
      image: "assets/images/venues1.jpg",
      rating: 4.8,
      features: ["Indoor Hall", "Valet Parking", "In-house Catering"],
    ),
    Venue(
      name: "Royal Heritage",
      location: "Delhi",
      priceRange: "₹10L - ₹20L",
      capacity: 700,
      image: "assets/images/venue2.jpg",
      rating: 4.9,
      features: ["Palace Venue", "Large Lawns", "Bridal Suites"],
    ),
    Venue(
      name: "Sunset Banquet",
      location: "Goa",
      priceRange: "₹6L - ₹12L",
      capacity: 400,
      image: "assets/images/venue4.jpg",
      rating: 4.7,
      features: ["Beach Access", "Sunset Ceremony", "Sea View"],
    ),
    Venue(
      name: "Golden Orchid",
      location: "Jaipur",
      priceRange: "₹12L - ₹22L",
      capacity: 1000,
      image: "assets/images/venue3.jpg",
      rating: 4.9,
      features: ["Heritage Property", "Courtyard", "Luxury Rooms"],
    ),
    Venue(
      name: "Ocean View Resort",
      location: "Kerala",
      priceRange: "₹5L - ₹10L",
      capacity: 300,
      image: "assets/images/venue5.jpg",
      rating: 4.6,
      features: ["Backwater View", "Houseboat Option", "Resort"],
    ),
  ];

  // Filter options and state (unchanged)
  final List<int> capacityOptions = [300, 500, 700, 1000];
  final List<String> budgetOptions = ["₹5L+", "₹8L+", "₹10L+", "₹12L+"];
  int? _selectedCapacity;
  String? _selectedBudget;

  @override
  Widget build(BuildContext context) {
    List<Venue> filteredVenues = allVenues.where((venue) {
      final matchesCapacity =
          _selectedCapacity == null || venue.capacity >= _selectedCapacity!;
      bool matchesBudget = _selectedBudget == null;
      if (_selectedBudget != null) {
        final budgetStart =
            int.parse(_selectedBudget!.replaceAll(RegExp(r'[^0-9]'), ''));
        final venuePriceStart = int.parse(
            venue.priceRange.split(' - ')[0].replaceAll(RegExp(r'[^0-9]'), ''));
        matchesBudget = venuePriceStart >= budgetStart;
      }
      return matchesCapacity && matchesBudget;
    }).toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          _buildFilterSection(),
          _buildVenueList(filteredVenues),
        ],
      ),
    );
  }

  // --- WIDGET BUILDERS (AppBar and Filters are unchanged) ---

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 120,
      pinned: true,
      backgroundColor: AppTheme.accent,
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: false,
        titlePadding: const EdgeInsets.only(left: 20, bottom: 16),
        title: Text("Find Your Venue",
            style: AppTheme.textTheme.displayMedium?.copyWith(fontSize: 24)),
        background: Container(
            decoration:
                const BoxDecoration(gradient: AppTheme.primaryGradient)),
      ),
    );
  }

  SliverToBoxAdapter _buildFilterSection() {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        decoration: BoxDecoration(color: AppTheme.background, boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 5))
        ]),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildFilterChipGroup(
              title: "Capacity (Guests)",
              options: capacityOptions,
              selectedValue: _selectedCapacity,
              onSelected: (val) => setState(() =>
                  _selectedCapacity = (val == _selectedCapacity ? null : val)),
              labelBuilder: (val) => "$val+",
            ),
            const SizedBox(height: 12),
            _buildFilterChipGroup(
              title: "Budget (Starting From)",
              options: budgetOptions,
              selectedValue: _selectedBudget,
              onSelected: (val) => setState(() =>
                  _selectedBudget = (val == _selectedBudget ? null : val)),
              labelBuilder: (val) => val,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChipGroup<T>({
    required String title,
    required List<T> options,
    required T? selectedValue,
    required ValueChanged<T> onSelected,
    required String Function(T) labelBuilder,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Text(title,
              style: AppTheme.textTheme.titleLarge?.copyWith(fontSize: 14)),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 36,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            scrollDirection: Axis.horizontal,
            itemCount: options.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              final item = options[index];
              final isSelected = item == selectedValue;
              return ChoiceChip(
                label: Text(labelBuilder(item)),
                selected: isSelected,
                onSelected: (_) => onSelected(item),
                backgroundColor: AppTheme.white,
                selectedColor: AppTheme.accent,
                labelStyle: AppTheme.textTheme.bodyLarge?.copyWith(
                  fontSize: 13,
                  color: isSelected ? AppTheme.white : AppTheme.textDark,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(
                      color: isSelected
                          ? AppTheme.accent
                          : AppTheme.textLight.withOpacity(0.2)),
                ),
                showCheckmark: false,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              );
            },
          ),
        ),
      ],
    );
  }

  SliverPadding _buildVenueList(List<Venue> venues) {
    return SliverPadding(
      padding: const EdgeInsets.all(20.0),
      sliver: venues.isEmpty
          ? SliverFillRemaining(
              child: Center(
                  child: Text("No venues match your criteria.",
                      style: AppTheme.textTheme.bodyMedium)))
          : SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => VenueCard(venue: venues[index]),
                childCount: venues.length,
              ),
            ),
    );
  }
}

// --- COMPLETELY REDESIGNED VENUE CARD WIDGET ---

class VenueCard extends StatelessWidget {
  final Venue venue;
  const VenueCard({super.key, required this.venue});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: AppTheme.cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stack for Image and Price Tag
          Stack(
            children: [
              ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(20)),
                child: Image.asset(
                  venue.image ?? "assets/images/recent.jpg",
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    "Starting ${venue.priceRange.split(' - ')[0]}",
                    style: AppTheme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppTheme.accent,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Details Section
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(venue.name,
                    style: AppTheme.textTheme.displayLarge
                        ?.copyWith(fontSize: 22)),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildDetailRow(
                        Icons.people_alt_outlined, "${venue.capacity} Guests"),
                    _buildRating(venue.rating),
                  ],
                ),
                const SizedBox(height: 4),
                _buildDetailRow(Icons.location_on_outlined, venue.location),
                const Divider(height: 24),
                Text("Features",
                    style:
                        AppTheme.textTheme.titleLarge?.copyWith(fontSize: 14)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: venue.features
                      .map((feature) => Chip(
                            label: Text(feature),
                            backgroundColor: AppTheme.accent.withOpacity(0.1),
                            labelStyle: AppTheme.textTheme.bodySmall?.copyWith(
                                color: AppTheme.accent,
                                fontWeight: FontWeight.w600),
                            side: BorderSide.none,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        child: const Text("View Details"),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          foregroundColor: AppTheme.accent,
                          side: const BorderSide(color: AppTheme.accent),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        icon:
                            const Icon(Icons.favorite_border_rounded, size: 18),
                        label: const Text("Save"),
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          backgroundColor: AppTheme.accent,
                          foregroundColor: AppTheme.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: AppTheme.textLight, size: 16),
        const SizedBox(width: 8),
        Text(text, style: AppTheme.textTheme.bodyMedium),
      ],
    );
  }

  Widget _buildRating(double rating) {
    return Row(
      children: [
        const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
        const SizedBox(width: 4),
        Text(
          rating.toString(),
          style: AppTheme.textTheme.titleLarge?.copyWith(fontSize: 15),
        ),
      ],
    );
  }
}
