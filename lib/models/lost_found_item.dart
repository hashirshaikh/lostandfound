class LostFoundItem {
  final String title;
  final String location;
  final String date;
  final String author;
  final String category;
  final bool isFound;

  final String contact;
  final String? description;
  final String? imagePath;
  LostFoundItem({
    required this.title,
    required this.location,
    required this.date,
    required this.author,
    required this.category,
    required this.isFound,
    required this.contact,
    this.description,
    this.imagePath,
  });
}
