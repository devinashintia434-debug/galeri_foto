class Photo {
  int id;
  String title;
  String? description;
  String imageUrl;
  String imagePath;
  DateTime createdAt;

  Photo({
    required this.id,
    required this.title,
    this.description,
    required this.imageUrl,
    required this.imagePath,
    required this.createdAt,
  });
}