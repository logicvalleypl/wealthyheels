// class BookListingModel {
//   num? responseCode;
//   String? responseState;
//   String? responseText;
//   Data? data;
//
//   BookListingModel({
//     this.responseCode,
//     this.responseState,
//     this.responseText,
//     this.data,
//   });
//
//   factory BookListingModel.fromJson(Map<String, dynamic> json) => BookListingModel(
//     responseCode: json["responseCode"],
//     responseState: json["responseState"],
//     responseText: json["responseText"],
//     data: json["data"] == null ? null : Data.fromJson(json["data"]),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "responseCode": responseCode,
//     "responseState": responseState,
//     "responseText": responseText,
//     "data": data?.toJson(),
//   };
// }
//
// class Data {
//   num? total;
//   num? totalPages;
//   num? page;
//   num? limit;
//   List<Book>? books;
//
//   Data({
//     this.total,
//     this.totalPages,
//     this.page,
//     this.limit,
//     this.books,
//   });
//
//   factory Data.fromJson(Map<String, dynamic> json) => Data(
//     total: json["total"],
//     totalPages: json["total_pages"],
//     page: json["page"],
//     limit: json["limit"],
//     books: json["books"] == null
//         ? []
//         : List<Book>.from(json["books"]!.map((x) => Book.fromJson(x))),
//   );
//
//   Map<String, dynamic> toJson() => {
//     "total": total,
//     "total_pages": totalPages,
//     "page": page,
//     "limit": limit,
//     "books": books == null ? [] : List<dynamic>.from(books!.map((x) => x.toJson())),
//   };
// }
//
// class Book {
//   num? id;
//   String? title;
//   String? author;
//   String? description;
//   String? image;
//   int? charges;
//   String? link;
//   num? categoryId;
//
//   Book({
//     this.id,
//     this.title,
//     this.author,
//     this.description,
//     this.image,
//     this.charges,
//     this.link,
//     this.categoryId,
//   });
//
//   factory Book.fromJson(Map<String, dynamic> json) => Book(
//     id: json["id"],
//     title: json["title"],
//     author: json["author"],
//     description: json["description"],
//     image: json["image"],
//     charges: json["charges"],
//     link: json["link"],
//     categoryId: json["category_id"],
//   );
//
//   Map<String, dynamic> toJson() => {
//     "id": id,
//     "title": title,
//     "author": author,
//     "description": description,
//     "image": image,
//     "charges": charges,
//     "link": link,
//     "category_id": categoryId,
//   };
// }

class BookListingModel {
  num? responseCode;
  String? responseState;
  String? responseText;
  Data? data;

  BookListingModel({
    this.responseCode,
    this.responseState,
    this.responseText,
    this.data,
  });

  factory BookListingModel.fromJson(Map<String, dynamic> json) =>
      BookListingModel(
        responseCode:
            (json["responseCode"] is num)
                ? json["responseCode"]
                : (json["responseCode"] is String)
                ? num.tryParse(json["responseCode"])
                : null,
        responseState: json["responseState"]?.toString(),
        responseText: json["responseText"]?.toString(),
        data: json["data"] == null ? null : Data.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
    "responseCode": responseCode,
    "responseState": responseState,
    "responseText": responseText,
    "data": data?.toJson(),
  };
}

class Data {
  num? total;
  num? totalPages;
  num? page;
  num? limit;
  List<Book>? books;

  Data({this.total, this.totalPages, this.page, this.limit, this.books});

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    total:
        (json["total"] is num)
            ? json["total"]
            : (json["total"] is String)
            ? num.tryParse(json["total"])
            : null,
    totalPages:
        (json["total_pages"] is num)
            ? json["total_pages"]
            : (json["total_pages"] is String)
            ? num.tryParse(json["total_pages"])
            : null,
    page:
        (json["page"] is num)
            ? json["page"]
            : (json["page"] is String)
            ? num.tryParse(json["page"])
            : null,
    limit:
        (json["limit"] is num)
            ? json["limit"]
            : (json["limit"] is String)
            ? num.tryParse(json["limit"])
            : null,
    books:
        json["books"] == null
            ? []
            : List<Book>.from(json["books"]!.map((x) => Book.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "total": total,
    "total_pages": totalPages,
    "page": page,
    "limit": limit,
    "books":
        books == null ? [] : List<dynamic>.from(books!.map((x) => x.toJson())),
  };
}

class Book {
  num? id;
  String? title;
  String? author;
  String? description;
  String? image;
  num? charges;
  String? link;
  num? categoryId;

  Book({
    this.id,
    this.title,
    this.author,
    this.description,
    this.image,
    this.charges,
    this.link,
    this.categoryId,
  });

  factory Book.fromJson(Map<String, dynamic> json) => Book(
    id:
        (json["id"] is num)
            ? json["id"]
            : (json["id"] is String)
            ? num.tryParse(json["id"])
            : null,
    title: json["title"]?.toString(),
    author: json["author"]?.toString(),
    description: json["description"]?.toString(),
    image: json["image"]?.toString(),
    charges:
        (json["charges"] is num)
            ? json["charges"]
            : (json["charges"] is String)
            ? num.tryParse(json["charges"])
            : null,
    link: json["link"]?.toString(),
    categoryId:
        (json["category_id"] is num)
            ? json["category_id"]
            : (json["category_id"] is String)
            ? num.tryParse(json["category_id"])
            : null,
  );

  get coverImage => null;

  Map<String, dynamic> toJson() => {
    "id": id,
    "title": title,
    "author": author,
    "description": description,
    "image": image,
    "charges": charges,
    "link": link,
    "category_id": categoryId,
  };
}
