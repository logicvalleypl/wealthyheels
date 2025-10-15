// class BookResponse {
//   final int responseCode;
//   final String responseState;
//   final String responseText;
//   final BookData data;

//   BookResponse({
//     required this.responseCode,
//     required this.responseState,
//     required this.responseText,
//     required this.data,
//   });

//   factory BookResponse.fromJson(Map<String, dynamic> json) {
//     return BookResponse(
//       responseCode: json['responseCode'],
//       responseState: json['responseState'],
//       responseText: json['responseText'],
//       data: BookData.fromJson(json['data']),
//     );
//   }
// }

// class BookData {
//   final int total;
//   final int totalPages;
//   final int page;
//   final int limit;
//   final List<Book> books;

//   BookData({
//     required this.total,
//     required this.totalPages,
//     required this.page,
//     required this.limit,
//     required this.books,
//   });

//   factory BookData.fromJson(Map<String, dynamic> json) {
//     return BookData(
//       total: json['total'],
//       totalPages: json['total_pages'],
//       page: json['page'],
//       limit: json['limit'],
//       books:
//           (json['books'] as List<dynamic>)
//               .map((book) => Book.fromJson(book))
//               .toList(),
//     );
//   }
// }

// class Book {
//   final int id;
//   final String title;
//   final String author;
//   final String description;
//   final String image;
//   final String excel;
//   final double charges;
//   final String? link;
//   final String categoryName;
//   final String createdBy;
//   final String updatedBy;

//   Book({
//     required this.id,
//     required this.title,
//     required this.author,
//     required this.description,
//     required this.image,
//     required this.excel,
//     required this.charges,
//     this.link,
//     required this.categoryName,
//     required this.createdBy,
//     required this.updatedBy,
//   });

//   factory Book.fromJson(Map<String, dynamic> json) {
//     return Book(
//       id: json['id'],
//       title: json['title'],
//       author: json['author'],
//       description: json['description'],
//       image: json['image'],
//       excel: json['excel'],
//       charges:
//           (json['charges'] is int)
//               ? (json['charges'] as int).toDouble()
//               : (json['charges'] ?? 0.0).toDouble(),
//       link: json['link'],
//       categoryName: json['category_name'],
//       createdBy: json['created_by'],
//       updatedBy: json['updated_by'],
//     );
//   }
// }

// 📁 book_template_response.dart

class BookTemplateResponse {
  final int? responseCode;
  final String? responseState;
  final String? responseText;
  final BookData? data;

  BookTemplateResponse({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory BookTemplateResponse.fromJson(Map<String, dynamic> json) {
    return BookTemplateResponse(
      responseCode: json['responseCode'] as int?,
      responseState: json['responseState'] as String?,
      responseText: json['responseText'] as String?,
      data: json['data'] != null ? BookData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'responseCode': responseCode,
      'responseState': responseState,
      'responseText': responseText,
      'data': data?.toJson(),
    };
  }
}

class BookData {
  final int? total;
  final int? totalPages;
  final int? page;
  final int? limit;
  final List<Book>? books;

  BookData({this.total, this.totalPages, this.page, this.limit, this.books});

  factory BookData.fromJson(Map<String, dynamic> json) {
    return BookData(
      total: json['total'] as int?,
      totalPages: json['total_pages'] as int?,
      page: json['page'] as int?,
      limit: json['limit'] as int?,
      books:
          (json['books'] as List<dynamic>?)
              ?.map((item) => Book.fromJson(item))
              .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total': total,
      'total_pages': totalPages,
      'page': page,
      'limit': limit,
      'books': books?.map((b) => b.toJson()).toList(),
    };
  }
}

class Book {
  final int? id;
  final String? title;
  final String? author;
  final String? description;
  final String? image;
  final String? excel;
  final double? charges;
  final String? link;
  final String? categoryName;
  final String? createdBy;
  final String? updatedBy;

  Book({
    this.id,
    this.title,
    this.author,
    this.description,
    this.image,
    this.excel,
    this.charges,
    this.link,
    this.categoryName,
    this.createdBy,
    this.updatedBy,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as int?,
      title: json['title'] as String?,
      author: json['author'] as String?,
      description: json['description'] as String?,
      image: json['image'] as String?,
      excel: json['excel'] as String?,
      charges:
          (json['charges'] is int)
              ? (json['charges'] as int).toDouble()
              : (json['charges'] as num?)?.toDouble(),
      link: json['link']?.toString(),
      categoryName: json['category_name'] as String?,
      createdBy: json['created_by'] as String?,
      updatedBy: json['updated_by'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'description': description,
      'image': image,
      'excel': excel,
      'charges': charges,
      'link': link,
      'category_name': categoryName,
      'created_by': createdBy,
      'updated_by': updatedBy,
    };
  }
}
