class News {
  final int id;
  final String title;
  final String body;
  final String imageUrl;
  final String date;
  bool isFavorite;

  News({
    required this.id,
    required this.title,
    required this.body,
    required this.imageUrl,
    required this.date,
    this.isFavorite = false,
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      // Tăng kích thước ảnh để sắc nét
      imageUrl: 'https://picsum.photos/1080/720?random=${json['id']}',
      date: "16/04/2026",
    );
  }
}