class Venue {
  final String name;
  final String location;
  final String priceRange;
  final int capacity;
  final String? image; // Optional image field
  final double rating;
  final List<String> features;

  Venue({
    required this.name,
    required this.location,
    required this.priceRange,
    required this.capacity,
    required this.image,
    required this.rating,
    required this.features,
  });
}
