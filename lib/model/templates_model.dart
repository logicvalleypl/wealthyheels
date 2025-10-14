class BookResponse {
  final int responseCode;
  final String responseState;
  final String responseText;
  final BookData data;

  BookResponse({
    required this.responseCode,
    required this.responseState,
    required this.responseText,
    required this.data,
  });

  factory BookResponse.fromJson(Map<String, dynamic> json) {
    return BookResponse(
      responseCode: json['responseCode'],
      responseState: json['responseState'],
      responseText: json['responseText'],
      data: BookData.fromJson(json['data']),
    );
  }
}

class BookData {
  final int total;
  final int totalPages;
  final int page;
  final int limit;
  final List<Book> books;

  BookData({
    required this.total,
    required this.totalPages,
    required this.page,
    required this.limit,
    required this.books,
  });

  factory BookData.fromJson(Map<String, dynamic> json) {
    return BookData(
      total: json['total'],
      totalPages: json['total_pages'],
      page: json['page'],
      limit: json['limit'],
      books:
          (json['books'] as List<dynamic>)
              .map((book) => Book.fromJson(book))
              .toList(),
    );
  }
}

class Book {
  final int id;
  final String title;
  final String author;
  final String description;
  final String image;
  final String excel;
  final double charges;
  final String? link;
  final String categoryName;
  final String createdBy;
  final String updatedBy;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.image,
    required this.excel,
    required this.charges,
    this.link,
    required this.categoryName,
    required this.createdBy,
    required this.updatedBy,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['title'],
      author: json['author'],
      description: json['description'],
      image: json['image'],
      excel: json['excel'],
      charges:
          (json['charges'] is int)
              ? (json['charges'] as int).toDouble()
              : (json['charges'] ?? 0.0).toDouble(),
      link: json['link'],
      categoryName: json['category_name'],
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
    );
  }
}
