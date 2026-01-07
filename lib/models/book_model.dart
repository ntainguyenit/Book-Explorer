class Book {
  final String id;
  final String title;
  final String subtitle;
  final String author;
  final String description;
  final String imageUrl;
  final String publisher;
  final String publishedDate;
  final int pageCount;
  final List<String> categories;
  final double averageRating;
  final int ratingsCount;
  final String previewLink;

  Book({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.author,
    required this.description,
    required this.imageUrl,
    required this.publisher,
    required this.publishedDate,
    required this.pageCount,
    required this.categories,
    required this.averageRating,
    required this.ratingsCount,
    required this.previewLink,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    final volumeInfo = json['volumeInfo'] ?? {};

    String authorText = 'Unknown Author';
    if (volumeInfo['authors'] != null) {
      final list = volumeInfo['authors'] as List;
      if (list.isNotEmpty) {
        authorText = list.join(", ");
      }
    }

    List<String> categoryList = [];
    if (volumeInfo['categories'] != null) {
      categoryList =
          (volumeInfo['categories'] as List).map((e) => e.toString()).toList();
    }

    String img = '';
    if (volumeInfo['imageLinks'] != null) {
      img = volumeInfo['imageLinks']['thumbnail'] ??
          volumeInfo['imageLinks']['smallThumbnail'] ??
          '';
    }

    if (img.isNotEmpty && img.startsWith('http://')) {
      img = img.replaceFirst('http://', 'https://');
    }
    if (img.isEmpty) {
      img = 'https://via.placeholder.com/150';
    }

    return Book(
      id: json['id'] ?? '',
      title: volumeInfo['title'] ?? 'No Title',
      subtitle: volumeInfo['subtitle'] ?? '',
      author: authorText,
      description: volumeInfo['description'] ?? 'Không có mô tả.',
      imageUrl: img,
      publisher: volumeInfo['publisher'] ?? 'N/A',
      publishedDate: volumeInfo['publishedDate'] ?? 'N/A',
      pageCount: volumeInfo['pageCount'] ?? 0,
      categories: categoryList,
      averageRating: (volumeInfo['averageRating'] is num)
          ? (volumeInfo['averageRating'] as num).toDouble()
          : 0.0,
      ratingsCount: (volumeInfo['ratingsCount'] is num)
          ? (volumeInfo['ratingsCount'] as num).toInt()
          : 0,
      previewLink: volumeInfo['previewLink'] ?? '',
    );
  }
}
